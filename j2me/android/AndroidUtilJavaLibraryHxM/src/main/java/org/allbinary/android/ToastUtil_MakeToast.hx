// Generated Code Do Not Modify
package org.allbinary.android;

import android.content.Context;
import android.view.View;
import android.widget.Toast;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

//A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
@:allow(org.allbinary.android) class ToastUtil_MakeToast implements Runnable {
    private final context : Context;
    private final string : String;
    private final time : Int;
    public function new(context : Context, string : String, time : Int) {
        this.context = context;
        this.string = string;
        this.time = time;
    }

    public function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            Toast.makeText(this.context, this.string, this.time).show();
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }

}

