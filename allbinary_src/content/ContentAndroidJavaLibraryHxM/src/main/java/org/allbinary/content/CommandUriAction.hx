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
package org.allbinary.content;

import javax.microedition.lcdui.Command;
import android.content.Intent;
import android.net.Uri;
import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CommandUriAction {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CommandUriAction();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : CommandUriAction;
    private static function get_instance() : CommandUriAction { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CommandUriAction
    #else
    private static final instance : CommandUriAction = new CommandUriAction()
    #end
    ;
    public static function getInstance() : CommandUriAction {
        return CommandUriAction.instance;
    }

    private var hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function add(command : Command, url : String) : Void {
        this.hashtable.put(command, url);
    }

    public function process(command : Command) : Void {
        try {
            var intent : Intent = this.getIntent(command);
            ResourceUtil.getInstance().getContext().startActivity(intent);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
    }

    public function getIntent(command : Command) : Intent {
        var url : String = (cast this.hashtable.get(command) : String);
        var uri : Uri = Uri.parse(url);
        var intent : Intent = new Intent(Intent.ACTION_VIEW, uri);
        return intent;
    }

    public function new() {
    }
}

