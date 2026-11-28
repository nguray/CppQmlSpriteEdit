#include "sprites.h"

Sprites::Sprites(QQuickItem *parent)
    : QQuickPaintedItem(parent)
{
    // 1. Enable left mouse button events
    setAcceptedMouseButtons(Qt::LeftButton|Qt::RightButton);

    // 2. Enable hover events (optional)
    setAcceptHoverEvents(true);

    setFillColor(QColor(246,246,240));

}

Sprites::~Sprites()
{

}

void Sprites::mousePressEvent(QMouseEvent *event)
{
    QPoint p = event->position().toPoint();
    if (event->button() == Qt::LeftButton){
        //--
        if (cellsRect.contains(p)){
            int iNewSelectCell = p.y()/cellSize;
            if (iNewSelectCell!=iSelectCell){
                auto img = images[iNewSelectCell];
                if (img==nullptr){

                    emit contextMenuRequested(event->position().x(), event->position().y());

                    // QMenu menu(this);
                    // QAction *newAct = menu.addAction("New Image");
                    // QAction *loadAct = menu.addAction("Load Image");

                    // iSelectCellPopupMenu = iNewSelectCell;

                    // // Connect actions to functions
                    // connect(newAct, &QAction::triggered, this, &Sprites::onNewSpritePopup);
                    // connect(loadAct, &QAction::triggered, this, &Sprites::onLoadCurrentSprite);


                    // // Display the menu at the exact click location
                    // menu.exec(event->globalPosition().toPoint());


                }else{
                    // iSelectCell = iNewSelectCell;
                    // auto spr = images[iSelectCell];
                    // emit spriteChanged(spr);
                    // QString filename = QFileInfo(spr->fileName).fileName();
                    // emit(fileNameChanged(filename));
                    // update();
                }
            }
        }
    }

    event->accept(); // Prevents the event from propagating further

}

void Sprites::mouseMoveEvent(QMouseEvent *event)
{

    event->accept(); // Prevents the event from propagating further

}

void Sprites::mouseReleaseEvent(QMouseEvent *event)
{
    if (event->button() == Qt::LeftButton) {
        event->accept();
    }
}

void Sprites::hoverEnterEvent(QHoverEvent *event)
{
    // m_hovered = true;
    // update(); // Repaint to show hover state
    event->accept();
}

void Sprites::hoverLeaveEvent(QHoverEvent *event)
{
    // m_hovered = false;
    // update(); // Repaint to restore normal state
    event->accept();
}

void Sprites::geometryChange(const QRectF &newGeometry, const QRectF &oldGeometry)
{
    QQuickPaintedItem::geometryChange(newGeometry, oldGeometry);

    if (newGeometry!=oldGeometry){
        cellSize = newGeometry.height()/NB_SPRITES;
        setImplicitWidth(cellSize);
    }
}

void Sprites::drawCells(QPainter *painter)
{
    painter->setPen(QPen(QColor(128,128,128,255), 1, Qt::SolidLine, Qt::RoundCap,
                         Qt::RoundJoin));

    int y;
    int xLeft = 0;
    int xRight = cellSize - 1;
    for (int i = 0; i<=NB_SPRITES; i++){
        y = i * cellSize;
        painter->drawLine(QPoint(xLeft,y),QPoint(xRight,y));
    }

    painter->drawLine(QPoint(xLeft,0),QPoint(xLeft,y));
    painter->drawLine(QPoint(xRight,0),QPoint(xRight,y));

    cellsRect.setCoords(xLeft,0,xRight,y);

}

void Sprites::drawSelectMark(QPainter *painter)
{
    int xLeft = 1;
    int xRight = cellSize - 2;
    int yTop = iSelectCell * cellSize + 1;
    int yBottom = yTop + cellSize - 2;

    painter->setPen(QPen(QColor(255,0,0,255), 2, Qt::SolidLine, Qt::RoundCap,
                         Qt::RoundJoin));

    //-- TopLeft Corner
    painter->drawLine(QPoint(xLeft,yTop+8),QPoint(xLeft,yTop));
    painter->drawLine(QPoint(xLeft,yTop),QPoint(xLeft+8,yTop));

    //-- TopRight Corner
    painter->drawLine(QPoint(xRight-8,yTop),QPoint(xRight,yTop));
    painter->drawLine(QPoint(xRight,yTop),QPoint(xRight,yTop+8));

    //-- Bottom Right Corner
    painter->drawLine(QPoint(xRight,yBottom-8),QPoint(xRight,yBottom));
    painter->drawLine(QPoint(xRight,yBottom),QPoint(xRight-8,yBottom));

    //-- BottomLeft Corner
    painter->drawLine(QPoint(xLeft+8,yBottom),QPoint(xLeft,yBottom));
    painter->drawLine(QPoint(xLeft,yBottom),QPoint(xLeft,yBottom-8));

}

void Sprites::drawSprites(QPainter *painter)
{
    int imgWidth,imgHeight;
    int yTop = 0;
    for (auto &img : images){
        if (!img.isNull()){
            imgWidth  = img->width();
            imgHeight = img->height();
            painter->drawImage(QRect(cellSize/2 - imgWidth/2,yTop + cellSize/2 - imgHeight/2,imgWidth,imgHeight),
                               *img, img->rect());
        }
        yTop += cellSize;
    }
}


void Sprites::paint(QPainter *painter)
{
    drawCells(painter);

    drawSelectMark(painter);

    drawSprites(painter);

}

void Sprites::newSprite(int w, int h)
{
    auto spr = QSharedPointer<SpriteImage>::create(w, h, QImage::Format_ARGB32);
    spr->fill(QColor(0, 0, 0, 0));
    images[iSelectCell] = spr;
    emit spriteChanged(spr);
    emit(fileNameChanged(""));
    update();
}

//oid Sprites::onNewSpritePopup()
//{

    // NewSpriteDlg dlg(this);

    // if (dlg.exec() == QDialog::Accepted) {
    //     // User clicked OK - extract data here if needed
    //     qDebug() << "New Sprite OK";
    //     iSelectCell = iSelectCellPopupMenu;
    //     newSprite(dlg.getSpriteWidth(), dlg.getSpriteHeight());
    // } else {
    //     // User clicked Cancel or closed the window
    //     qDebug() << "New Sprite Cancel";
    // }

//}

void Sprites::onNewSprite()
{
    // NewSpriteDlg dlg(this);

    // if (dlg.exec() == QDialog::Accepted) {
    //     // User clicked OK - extract data here if needed
    //     qDebug() << "New Sprite OK";
    //     newSprite(dlg.getSpriteWidth(), dlg.getSpriteHeight());
    // } else {
    //     // User clicked Cancel or closed the window
    //     qDebug() << "New Sprite Cancel";
    // }

}

void Sprites::loadCurrentSprite(QString fullPathName)
{
    // auto spr = QSharedPointer<SpriteImage>::create();
    // spr->load( fullPathName);
    // images[iSelectCell] = spr;
    // spr->fileName = fullPathName;
    // emit spriteChanged(spr);
    // emit(enableSave(false));
    // QString filename = QFileInfo(fullPathName).fileName();
    // emit(fileNameChanged(filename));
    // qDebug() << "FileName : " << filename;
    // update();
}

void Sprites::onLoadCurrentSprite()
{
    // // Open the file dialog
    // // Read the last path, fallback to the Home directory if it doesn't exist yet

    // QSettings settings("MyCompany", "SpriteEditor");

    // QString lastOpenDir = settings.value("lastOpenDir", QDir::homePath()).toString();

    // QString filePathName = QFileDialog::getOpenFileName(
    //     this,                           // Parent widget
    //     tr("Open Document"),            // Dialog window title
    //     lastOpenDir,         // Starting directory
    //     tr("png (*.png);;All Files (*.*)") // File filters
    //     );

    // // Check if the user selected a file or cancelled
    // if (!filePathName.isEmpty()) {
    //     qDebug() << "Selected file path:" << filePathName;

    //     QString msg = "Loading " + QFileInfo(filePathName).fileName();
    //     emit showStatusMessage(msg, 3000); // 3 seconds

    //     // Proceed with reading the file...
    //     iSelectCell = iSelectCellPopupMenu;
    //     loadCurrentSprite(filePathName);

    //     QString newDir = QFileInfo(filePathName).absolutePath();
    //     settings.setValue("lastOpenDir", newDir);


    // } else {
    //     qDebug() << "File selection cancelled.";
    // }

}

void Sprites::onSaveCurrentSprite()
{
    // if (images[iSelectCell]->fModified){
    //     auto currentFileName = images[iSelectCell]->fileName;
    //     if (currentFileName.isEmpty()){
    //         onSaveAsCurrentSprite();
    //     }else{
    //         auto spr = images[iSelectCell];
    //         if (!spr.isNull()){
    //             QString msg = "Saving " + QFileInfo(currentFileName).fileName();
    //             emit showStatusMessage(msg, 3000); // 3 seconds
    //             spr->save(currentFileName,"PNG");
    //         }
    //         spr->fModified = false;
    //         emit(enableSave(false));
    //     }
    // }
}

void Sprites::onSaveAsCurrentSprite()
{
    // auto spr = images[iSelectCell];
    // QString fileName = spr->fileName;
    // if (fileName.isEmpty()){
    //     fileName = "./untitled.png";
    // }
    // QString filePath = QFileDialog::getSaveFileName(
    //     this,
    //     tr("Save File"),
    //     fileName,
    //     tr("png (*.png);;All Files (*)")
    //     );

    // if (!filePath.isEmpty()) {
    //     if (!filePath.endsWith(".PNG", Qt::CaseInsensitive)) {
    //         filePath += ".png";
    //         qDebug() << "Selected file path:" << filePath;
    //     }
    //     if (!spr.isNull()){
    //         QString msg = "Saving " + QFileInfo(filePath).fileName();
    //         emit showStatusMessage(msg, 3000); // 3 seconds
    //         spr->save(filePath,"PNG");
    //         spr->fileName = filePath;
    //         spr->fModified = false;
    //         emit(enableSave(false));
    //         QString filename = QFileInfo(spr->fileName).fileName();
    //         emit(fileNameChanged(filename));
    //     }
    // }
}

void Sprites::onImageChanged()
{
    images[iSelectCell]->fModified = true;
    update();
}


