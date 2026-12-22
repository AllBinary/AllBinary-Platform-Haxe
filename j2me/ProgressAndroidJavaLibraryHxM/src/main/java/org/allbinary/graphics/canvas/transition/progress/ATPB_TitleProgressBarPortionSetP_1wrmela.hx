/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.graphics.canvas.transition.progress;

import javax.microedition.lcdui.Graphics;
import org.allbinary.android.activity.NullProgressActivity;
import org.allbinary.android.activity.ProgressActivityInterface;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.graphics.canvas.transition.progress) class ATPB_TitleProgressBarPortionSetP_1wrmela implements Runnable {
    public var jouter : AndroidTitleProgressBar;
    private final androidTitleProgressBar : AndroidTitleProgressBar;
    public function new(jouter : AndroidTitleProgressBar, androidTitleProgressBar : AndroidTitleProgressBar) {
        this.jouter = jouter;
        this.androidTitleProgressBar = androidTitleProgressBar;
    }

    public function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        try {
            final value : Int = jre.lang.JavaNumber.toInt((this.androidTitleProgressBar.getValue() + jre.lang.JavaNumber.divide(this.androidTitleProgressBar.getMaxValue(), this.androidTitleProgressBar.portion)));
            this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress(value);
        } catch (e : haxe.Exception) {
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }

}

