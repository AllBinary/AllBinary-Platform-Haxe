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
package org.allbinary.game.layer.resources;

import org.allbinary.game.configuration.GameConfigurationCentral;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicGameResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_stringBuffer = new StringMaker();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_stringBuffer : StringMaker;
    private static function get_stringBuffer() : StringMaker { ensureJavaStaticFields(); return jvalue_stringBuffer; }
    public static var stringBuffer(get, never) : StringMaker
    #else
    public static final stringBuffer : StringMaker = new StringMaker()
    #end
    ;
    public var RESOURCE : String = StringUtil.getInstance().EMPTY_STRING;
    public var RESOURCE_DESTROY : String = StringUtil.getInstance().EMPTY_STRING;
    public function new() {
    }

    public function init(ROOT : String, SIZE : haxe.ds.Vector<String>) : Void {
        try {
            var scale : Int = jre.lang.JavaObject.intValue(GameConfigurationCentral.getInstance().SCALE.getValue());
            if (scale > 1 && scale - 1 < SIZE.length) {
                this.append(ROOT, SIZE[scale - 1]);
            } else {
                throw new jre.lang.JavaException(Std.string(new StringMaker().append("Invalid Value: ").appendint(scale)));
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
        }
    }

    // throws Exception
    public function append(ROOT : String, sizeString : String) : Void {
        final DESTROY : String = "_destroy";
        final string : String = this.getString();
        BasicGameResources.stringBuffer.delete(0, jre.lang.JavaString.length(BasicGameResources.stringBuffer));
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE = Std.string(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete(0, jre.lang.JavaString.length(BasicGameResources.stringBuffer));
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(DESTROY);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE_DESTROY = Std.string(BasicGameResources.stringBuffer);
    }

    // throws Exception
    public function getString() : String {
        return GameGraphicsResourceUtil.getInstance().getName();
    }

}

