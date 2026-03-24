package com.crud.config;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.junit.jupiter.api.*;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.Statement;

import static org.junit.jupiter.api.Assertions.*;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
public class AppConfigTest {

    private static AnnotationConfigApplicationContext context;
    private static SessionFactory sessionFactory;

    @BeforeAll
    static void setUp() {
        context = new AnnotationConfigApplicationContext(AppConfig.class);
        sessionFactory = context.getBean(SessionFactory.class);
    }

    @AfterAll
    static void tearDown() {
        if (context != null) {
            context.close();
        }
    }

    @Test
    @Order(1)
    void testSessionFactoryExists() {
        assertNotNull(sessionFactory, "SessionFactory не должен быть null");
        System.out.println("✅ SessionFactory успешно создана");
    }

    @Test
    @Order(2)
    void testSessionCanBeOpened() {
        try (Session session = sessionFactory.openSession()) {
            assertNotNull(session, "Сессия не должна быть null");
            assertTrue(session.isConnected(), "Сессия должна быть подключена к БД");
            System.out.println("✅ Сессия успешно открыта");
        } catch (Exception e) {
            fail("Не удалось открыть сессию: " + e.getMessage());
        }
    }

    @Test
    @Order(3)
    void testJdbcConnection() {
        try (Session session = sessionFactory.openSession()) {
            session.doWork(connection -> {
                assertNotNull(connection, "JDBC соединение не должно быть null");
                assertFalse(connection.isClosed(), "Соединение должно быть открыто");

                DatabaseMetaData metaData = connection.getMetaData();
                String dbName = metaData.getDatabaseProductName();
                String dbVersion = metaData.getDatabaseProductVersion();

                System.out.println("✅ JDBC соединение успешно установлено");
                System.out.println("   База данных: " + dbName);
                System.out.println("   Версия: " + dbVersion);
                System.out.println("   URL: " + metaData.getURL());
                System.out.println("   Пользователь: " + metaData.getUserName());
            });
        } catch (Exception e) {
            fail("Ошибка подключения к БД: " + e.getMessage());
        }
    }

    @Test
    @Order(4)
    void testTablesCreated() {
        try (Session session = sessionFactory.openSession()) {
            session.doWork(connection -> {
                DatabaseMetaData metaData = connection.getMetaData();
                ResultSet tables = metaData.getTables(
                        connection.getCatalog(),
                        null,
                        "%",
                        new String[]{"TABLE"}
                );

                System.out.println("📋 Список таблиц в базе данных:");
                boolean hasTables = false;
                while (tables.next()) {
                    hasTables = true;
                    String tableName = tables.getString("TABLE_NAME");
                    System.out.println("   - " + tableName);
                }

                assertTrue(hasTables, "В базе данных должны быть таблицы");
                System.out.println("✅ Таблицы успешно созданы");
            });
        } catch (Exception e) {
            fail("Ошибка при проверке таблиц: " + e.getMessage());
        }
    }

    @Test
    @Order(5)
    void testSimpleQuery() {
        String sql = "SELECT 1 as test, NOW() as currentTimestamp";
        System.out.println("🔍 Выполняется SQL: " + sql);
        try (Session session = sessionFactory.openSession()) {
            session.doWork(connection -> {
                try (Statement stmt = connection.createStatement()) {
                    ResultSet rs = stmt.executeQuery(sql);
                }
            });
        }
    }
}