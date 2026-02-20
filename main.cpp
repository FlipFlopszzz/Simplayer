#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QDir>
#include <algorithm>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(&engine, &QQmlApplicationEngine::quit, &app, &QGuiApplication::quit);

    QUrl source;
    if (argc > 1) {
        QString filePath = QString::fromLocal8Bit(argv[1]);
        source = QUrl::fromUserInput(filePath, QDir::currentPath());
    }

    QVariantMap initialProperties{
        {"source", source}
    };

    engine.setInitialProperties(initialProperties);
    engine.loadFromModule("MediaPlayer", "Main");

    return app.exec();
}
