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
package org.allbinary.logic.visual.transform.template.util;

import jre.util.HashMap;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.regex.replace.Replace;
import org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData;
import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData;
import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformTemplateCustomizerUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformTemplateCustomizerUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformTemplateCustomizerUtil;
    private static function get_instance() : TransformTemplateCustomizerUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformTemplateCustomizerUtil
    #else
    private static final instance : TransformTemplateCustomizerUtil = new TransformTemplateCustomizerUtil()
    #end
    ;
    public static function getInstance() : TransformTemplateCustomizerUtil {
        return TransformTemplateCustomizerUtil.instance;
    }

    private final CUSTOMIZER_NAME : String;
    private final BODY_VIEWNAMEKEY : String;
    private final TITLE_VIEWNAMEKEY : String;
    private final GLOBALS_NEW : String;
    private final GLOBALS_INSERT : String;
    private final GLOBALS_DELETE : String;
    private final GLOBALS_EDIT : String;
    private final GLOBALS_UPDATE : String;
    public function new() {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final SPACE : String = CommonSeps.getInstance().SPACE;
        this.CUSTOMIZER_NAME = SPACE + jre.lang.JavaField.text(CustomizerTransformInfoData.NAME);
        this.BODY_VIEWNAMEKEY = SPACE + jre.lang.JavaField.text(BodyData.getInstance().VIEWNAMEKEY);
        this.TITLE_VIEWNAMEKEY = SPACE + jre.lang.JavaField.text(TitleData.getInstance().VIEWNAMEKEY);
        this.GLOBALS_NEW = jre.lang.JavaField.text(GLOBALS2.NEW) + SPACE;
        this.GLOBALS_INSERT = jre.lang.JavaField.text(commonStrings.INSERT) + SPACE;
        this.GLOBALS_DELETE = jre.lang.JavaField.text(commonStrings.DELETE) + SPACE;
        this.GLOBALS_EDIT = jre.lang.JavaField.text(GLOBALS2.EDIT) + SPACE;
        this.GLOBALS_UPDATE = jre.lang.JavaField.text(commonStrings.UPDATE) + SPACE;
    }

    public function getPageNameHack(viewName : String, storeName : String) : String {
        final SPACE : String = CommonSeps.getInstance().SPACE;
        final ONE_EMPTY_STRING_ARRAY : haxe.ds.Vector<String> = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([viewName + SPACE] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([storeName + SPACE] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.CUSTOMIZER_NAME] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.BODY_VIEWNAMEKEY] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.TITLE_VIEWNAMEKEY] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.GLOBALS_NEW] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.GLOBALS_INSERT] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.GLOBALS_DELETE] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.GLOBALS_EDIT] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(haxe.ds.Vector.fromArrayCopy(([this.GLOBALS_UPDATE] : Array<String>)), ONE_EMPTY_STRING_ARRAY);
        var replace : Replace = null;
        var rootViewName : String = replace.all(viewName);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("RootViewName for ObjectConfig: " + rootViewName, this, "getPageNameHack");
        }
        return rootViewName;
    }

}

