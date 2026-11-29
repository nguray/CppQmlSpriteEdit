#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "editarea.h"
#include "palette.h"
#include "sprites.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("CppQmlSpriteEdit", "Main");


    QObject *root = engine.rootObjects().first();
    auto *palette = root->findChild<Palette *>("mypalette");
    auto *editarea = root->findChild<EditArea *>("myeditarea");
    auto *sprites = root->findChild<Sprites *>("mysprites");

    if (palette && editarea && sprites) {
        // Wiring Signal/Slots between Palette and Editarea
        QObject::connect(palette, &Palette::foregroundColorChanged,
                         editarea, &EditArea::onForegroundColorChanged);

        QObject::connect(editarea, &EditArea::pickImageColor,
                         palette, &Palette::onSetForegroundColor);

        // Wiring Signal/Slots between Sprites and Editarea
        QObject::connect(sprites, &Sprites::spriteChanged,
                         editarea, &EditArea::onSpriteChanged);

        QObject::connect(editarea, &EditArea::imageModified,
                         sprites, &Sprites::onImageModified);

        sprites->newSprite(64,64);

        // Load backup colors after wiring to allow EditArea be notify of color changed
        palette->load(".","myPalette.txt");
    }

    return QGuiApplication::exec();
}
