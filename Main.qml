import QtQuick 2.15

Window {
    width: 303
    height: 423
    visible: true
    title: "My first QML app"

    Rectangle {
        anchors.fill: parent

    //флаг, определяющий была ли нажата клавиша "+"
    property bool wasPlusPressed : false
    //флаг, сигнализирующий о том, что при след. вводе необходимо очистить поле ввода
    property bool shouldClear: false
    //текущая сумма
    property int sum : 0
    //максимальная длина результата/вводимого числа
    property int maxLen: 9

    //функция, обрабатывающее нажатие клавиши-цифры
    function numClicked(value)
    {
        if (shouldClear)
        {
            outputEdit.text = "";
            shouldClear = false;
        }
        if(outputEdit.text.length < maxLen)
        {
            outputEdit.text += value;
        }
    }
        Button {
            id: zeroButton
            x: 40
            y: 94
            width: 57
            height: 51
            textColor: "#000000"
            labelSize: 25
            label: "0"
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('0');
            }
        }
        Button {
            id: plusButton
            x: 121

            y: 94
            width: 57
            height: 51
            labelSize: 25
            label: "+"
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                sum = outputEdit.text * 1;
                wasPlusPressed = true;
                shouldClear = true;
            }
        }
        Button {
            id: eqButton
            x: 201
            y: 94
            width: 57
            height: 51
            labelSize: 25
            label: "="
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                if (wasPlusPressed)
                {
                    if (outputEdit.text !== "")
                    {
                        sum = outputEdit.text * 1 + sum;
                        if ((sum + '').length <= maxLen)
                        {
                            outputEdit.text = sum;
                        }
                        else
                        {
                            outputEdit.text = "too much :(";
                        }
                    }
                }
                wasPlusPressed = false;
            }
        }
        Button {
            id: oneButton
            x: 40
            y: 163
            width: 57
            height: 51
            label: "1"

            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('1');
            }
        }
        Button {
            id: twoButton
            x: 121
            y: 163
            width: 57
            height: 51
            label: "2"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('2');
            }
        }
        Button {
            id: threeButton
            x: 201
            y: 163
            width: 57
            height: 51
            label: "3"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('3');
            }
        }
        Button {
            id: fourButton
            x: 40
            y: 232
            width: 57
            height: 51
            label: "4"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('4');
            }
        }
        Button {
            id: fiveButton
            x: 121
            y: 232
            width: 57
            height: 51
            label: "5"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('5');
            }
        }
        Button {
            id: sixButton
            x: 201
            y: 232
            width: 57
            height: 51
            label: "6"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('6');
            }
        }
        Button {
            id: sevenButton
            x: 40
            y: 301
            width: 57
            height: 51
            label: "7"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('7');
            }
        }
        Button {
            id: eightButton
            x: 121
            y: 301
            width: 57
            height: 51
            label: "8"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('8');
            }
        }
        Button {
            id: nineButton
            x: 201
            y: 301
            width: 57
            height: 51
            label: "9"
            labelSize: 25
            buttonWidth: 100
            buttonHeight: 100
            onButtonClick:
            {
                numClicked('9');
            }
        }
        Button {
            id: clearButton
            x: 40
            y: 368
            width: 218
            height: 23
            labelSize: 12
            buttonWidth: 100
            label: "CLEAR"
            buttonHeight: 100
            onButtonClick:
            {
                outputEdit.text = "";
                sum = 0;
                wasPlusPressed = false;
            }
        }
        Rectangle {
            id: rectangle1
            x: 40
            y: 21
            width: 218
            height: 50
            color: "lightblue"
        }
        TextEdit {
            id: outputEdit
            x: 46
            y: 29
            width: 205
            height: 34
            color: "#000000"
            text: qsTr("")
            selectedTextColor: "#000000"
            selectionColor: "#000000"
            horizontalAlignment: TextEdit.AlignRight
            readOnly: true
            cursorVisible: false
            font.bold: true
            font.pixelSize: 30
        }
}
}
