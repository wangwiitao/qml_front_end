#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include "objectlistwrapper.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQuickStyle::setStyle("Material");

    ObjectListWrapper wrapper;

    if (!wrapper.initialize(&app))
    {
        return -1;
    }

    return QGuiApplication::exec();
}
