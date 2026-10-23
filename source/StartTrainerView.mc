import Toybox.Activity;
import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

class StartTrainerView extends WatchUi.DataField {
    const SESSION_SECONDS = 30;

    var mRoundStartTime as Number? = null;
    var mElapsedSeconds as Number = 0;
    var mSignalSecond as Number = 0;
    var mSignalPlayed as Boolean = false;
    var mState as String = "ready";
    var mButtonLeft as Number = 0;
    var mButtonTop as Number = 0;
    var mButtonRight as Number = 0;
    var mButtonBottom as Number = 0;

    function initialize() {
        DataField.initialize();
        Math.srand(System.getTimer());
    }

    function startSession() as Void {
        System.println("StartTrainer: startSession requested");
        mRoundStartTime = System.getTimer();
        mSignalSecond = (Math.rand() % (SESSION_SECONDS - 1)) + 1;
        mElapsedSeconds = 0;
        mSignalPlayed = false;
        mState = "waiting";
        System.println(
            "StartTrainer: round started signalSecond=" +
            mSignalSecond.toString()
        );
    }

    function debugButtonTap(x as Number, y as Number) as Boolean {
        var hit = mButtonRight > mButtonLeft &&
            mButtonBottom > mButtonTop &&
            x >= mButtonLeft &&
            x <= mButtonRight &&
            y >= mButtonTop &&
            y <= mButtonBottom;
        System.println(
            "StartTrainer: tap x=" + x.toString() +
            " y=" + y.toString() +
            " button=[" + mButtonLeft.toString() +
            "," + mButtonTop.toString() +
            "]-[" + mButtonRight.toString() +
            "," + mButtonBottom.toString() +
            "] hit=" + hit.toString()
        );
        return hit;
    }

    function compute(info as Activity.Info) as Void {
        updateRoundState();
    }

    function updateRoundState() as Void {
        if (mRoundStartTime == null ||
            mState == "ready" ||
            mState == "finished") {
            return;
        }

        var roundStartTime = mRoundStartTime as Number;
        mElapsedSeconds = (System.getTimer() - roundStartTime) / 1000;

        var signalReached = mElapsedSeconds >= mSignalSecond;
        var beforeDeadline = mElapsedSeconds < SESSION_SECONDS;
        if (!beforeDeadline) {
            mState = "finished";
            System.println("StartTrainer: state=finished");
        } else if (signalReached) {
            mState = "go";
            if (!mSignalPlayed) {
                mSignalPlayed = true;
                System.println(
                    "StartTrainer: state=go elapsedSeconds=" +
                    mElapsedSeconds.toString()
                );
                Attention.playTone({
                    :toneProfile => [
                        new Attention.ToneProfile(2200, 1000)
                    ],
                    :repeatCount => 1
                });
            }
        } else {
            mState = "waiting";
        }
    }

    function onUpdate(dc as Dc) as Void {
        updateRoundState();
        System.println(
            "StartTrainer: onUpdate state=" + mState +
            " elapsedSeconds=" + mElapsedSeconds.toString() +
            " signalSecond=" + mSignalSecond.toString()
        );

        var centerX = dc.getWidth() / 2;
        var fieldWidth = dc.getWidth();
        var fieldHeight = dc.getHeight();
        var headline = "READY";
        var backgroundColor = Graphics.COLOR_BLACK;
        var foregroundColor = Graphics.COLOR_WHITE;

        if (mState == "waiting") {
            headline = "WAIT";
            backgroundColor = Graphics.COLOR_RED;
        } else if (mState == "go") {
            headline = "GO!";
            backgroundColor = Graphics.COLOR_GREEN;
        } else if (mState == "finished") {
            headline = "DONE";
        }

        dc.setColor(foregroundColor, backgroundColor);
        dc.clear();
        dc.fillRectangle(0, 0, fieldWidth, fieldHeight);

        if (dc.getHeight() >= 50) {
            dc.drawText(
                centerX,
                8,
                Graphics.FONT_MEDIUM,
                headline,
                Graphics.TEXT_JUSTIFY_CENTER
            );
        }

        if (dc.getHeight() >= 80) {
            var buttonWidth = dc.getWidth() < 170 ? dc.getWidth() - 20 : 150;
            var buttonHeight = 36;
            var buttonCenterY = (fieldHeight * 68) / 100;
            mButtonLeft = centerX - buttonWidth / 2;
            mButtonRight = centerX + buttonWidth / 2;
            mButtonTop = buttonCenterY - buttonHeight / 2;
            mButtonBottom = buttonCenterY + buttonHeight / 2;

            dc.setColor(foregroundColor, backgroundColor);
            dc.drawRectangle(
                mButtonLeft,
                mButtonTop,
                buttonWidth,
                buttonHeight
            );
            dc.drawText(
                centerX,
                buttonCenterY,
                Graphics.FONT_SMALL,
                mState == "ready" || mState == "finished" ? "START" : "RESTART",
                Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
            );
        }
    }
}
