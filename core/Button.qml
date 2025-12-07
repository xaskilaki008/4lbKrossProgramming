/*****************************************************************
***********
    **
    ** Copyright (C) 2012 Digia Plc and/or its subsidiary(-ies).
    ** Contact: http://www.qt-project.org/legal
    **
    ** This file is part of the QtQml module of the Qt Toolkit.
    **
    ** $QT_BEGIN_LICENSE:BSD$
    ** You may use this file under the terms of the BSD license as
follows:
    **
    ** "Redistribution and use in source and binary forms, with or
without
    ** modification, are permitted provided that the following
conditions are
    ** met:
    **   * Redistributions of source code must retain the above
copyright
    **     notice, this list of conditions and the following
disclaimer.
    **   * Redistributions in binary form must reproduce the above
copyright
    **     notice, this list of conditions and the following
disclaimer in
    **     the documentation and/or other materials provided with
the


9

    **     distribution.
    **   * Neither the name of Digia Plc and its Subsidiary(-ies)
nor the names
    **     of its contributors may be used to endorse or promote
products derived
    **     from this software without specific prior written
permission.
    **
    **
    ** THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND
CONTRIBUTORS
    ** "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING,
BUT NOT
    ** LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
FITNESS FOR
    ** A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
COPYRIGHT
    ** OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
INCIDENTAL,
    ** SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
BUT NOT
    ** LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE,
    ** DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED
AND ON ANY
    ** THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT
    ** (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT
OF THE USE
    ** OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
SUCH DAMAGE."
    **
    ** $QT_END_LICENSE$
    **

******************************************************************
**********/
    import QtQuick 2.0

    Rectangle {
        //идентификатор элемента
        id: button

        //эти свойства используются как константы, доступны также
        property int buttonHeight: 75
        property int buttonWidth: 150

        //свойство для хранения текста на кнопке
        property string label
        property color textColor: buttonLabel.color

        //цвет при наведении курсора
        property color onHoverColor: "lightsteelblue"
        property color borderColor: "transparent"

        //цвет кнопки
        property color buttonColor: "lightblue"

        property real labelSize: 14

        //свойства отображения
        radius: 6
        antialiasing: true
        border { width: 2; color: borderColor }
        width: buttonWidth; height: buttonHeight

        Text {
            id: buttonLabel
            anchors.centerIn: parent
            text: label     //привязываем текст к тексту "родителя"
            color: "#000000"
            font.pointSize: labelSize
        }

        //сигнал, который будет вызываться при нажатии
        signal buttonClick()

        //определяем "кликабельную" зону равную поверхности всей кнопки
        MouseArea {
            id: buttonMouseArea
            anchors.fill: parent    //размер равен размеру "родителя"
            onClicked: buttonClick()

            //если равно true, то будет вызываться onEntered и onExited при наведении/удалении курсора
            //false - необходимо кликнуть чтобы отработал mouse hover
            hoverEnabled: true

            //отобразить рамку, если навели курсор
            onEntered: parent.border.color = onHoverColor
            //удалить рамку при удалении курсора с кнопки
            onExited:  parent.border.color = borderColor
        }

        //изменить цвет кнопки при нажатии
        color: buttonMouseArea.pressed ? Qt.darker(buttonColor,
1.5) : buttonColor
        //анимация смены цвета
       Behavior on color { ColorAnimation{ duration: 55 } }

        //увеличить кнопку при нажатии

        scale: buttonMouseArea.pressed ? 1.1 : 1.00
        //анимация при увеличении кнопки
       Behavior on scale { NumberAnimation{ duration: 55 }}
}
