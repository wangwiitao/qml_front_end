#ifndef COUNTING_H
#define COUNTING_H

#include <QObject>

class Counting : public QObject
{
    Q_OBJECT
public:
    explicit Counting(QObject *parent = nullptr);

signals:
};

#endif // COUNTING_H
