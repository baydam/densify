#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QFont>
#include <QFontDatabase>

int main (int argc, char *argv[])
{
  QGuiApplication app (argc, argv);

  int fontId = QFontDatabase::addApplicationFont (":/fonts/Inter-Variable.ttf");

  if (fontId != -1) {
    QStringList fontFamilies = QFontDatabase::applicationFontFamilies (fontId);
    if (!fontFamilies.isEmpty ()) {
      QFont appFont (fontFamilies.at (0));
      app.setFont (appFont);
    }
  }

  QQmlApplicationEngine engine;
  QObject::connect (
      &engine, &QQmlApplicationEngine::objectCreationFailed, &app,
      [] () { QCoreApplication::exit (-1); }, Qt::QueuedConnection);
  engine.loadFromModule ("densify", "Main");
  return app.exec ();
}
