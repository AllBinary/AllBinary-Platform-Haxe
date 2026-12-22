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
package org.allbinary.input.automation.module.generic.configuration.profile;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.input.media.image.InputImageType;
import org.allbinary.logic.StdUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GenericProfileDataWorkerType implements GenericProfileDataWorkerTypeInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_hashMap = StdUtil.getInstance().createHashMap();
            jvalue_SAVED_CAPTURE = SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE;
            jvalue_SCREEN_CAPTURE = new GenericProfileDataWorkerType("Screen " + InputImageType.CAPTURE.getName());
            jvalue_COMPARISON = new GenericProfileDataWorkerType(InputImageType.COMPARISON.getName());
            jvalue_MOTION = new GenericProfileDataWorkerType(InputImageType.MOTION.getName());
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_hashMap : HashMap<Dynamic, Dynamic>;
    private static function get_hashMap() : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_hashMap; }
    private static function set_hashMap(v : HashMap<Dynamic, Dynamic>) : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_hashMap = v; }
    private static var hashMap(get, set) : HashMap<Dynamic, Dynamic>
    #else
    private static var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap()
    #end
    ;
    #if cpp
    private static var jvalue_SAVED_CAPTURE : GenericProfileDataWorkerType;
    private static function get_SAVED_CAPTURE() : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_SAVED_CAPTURE; }
    private static function set_SAVED_CAPTURE(v : GenericProfileDataWorkerType) : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_SAVED_CAPTURE = v; }
    public static var SAVED_CAPTURE(get, set) : GenericProfileDataWorkerType
    #else
    public static var SAVED_CAPTURE : GenericProfileDataWorkerType = SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE
    #end
    ;
    #if cpp
    private static var jvalue_SCREEN_CAPTURE : GenericProfileDataWorkerType;
    private static function get_SCREEN_CAPTURE() : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_SCREEN_CAPTURE; }
    private static function set_SCREEN_CAPTURE(v : GenericProfileDataWorkerType) : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_SCREEN_CAPTURE = v; }
    public static var SCREEN_CAPTURE(get, set) : GenericProfileDataWorkerType
    #else
    public static var SCREEN_CAPTURE : GenericProfileDataWorkerType = new GenericProfileDataWorkerType("Screen " + InputImageType.CAPTURE.getName())
    #end
    ;
    #if cpp
    private static var jvalue_COMPARISON : GenericProfileDataWorkerType;
    private static function get_COMPARISON() : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_COMPARISON; }
    private static function set_COMPARISON(v : GenericProfileDataWorkerType) : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_COMPARISON = v; }
    public static var COMPARISON(get, set) : GenericProfileDataWorkerType
    #else
    public static var COMPARISON : GenericProfileDataWorkerType = new GenericProfileDataWorkerType(InputImageType.COMPARISON.getName())
    #end
    ;
    #if cpp
    private static var jvalue_MOTION : GenericProfileDataWorkerType;
    private static function get_MOTION() : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_MOTION; }
    private static function set_MOTION(v : GenericProfileDataWorkerType) : GenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_MOTION = v; }
    public static var MOTION(get, set) : GenericProfileDataWorkerType
    #else
    public static var MOTION : GenericProfileDataWorkerType = new GenericProfileDataWorkerType(InputImageType.MOTION.getName())
    #end
    ;
    private var name : String = null;
    public function new(name : String) {
        this.setName(name);
        GenericProfileDataWorkerType.hashMap.put(this.getName(), this);
    }

    public function getName() : String {
        return this.name;
    }

    public function setName(name : String) : Void {
        this.name = name;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = ModDomHelper.createTextNode(document, GenericProfileDataWorkerData.NAME, this.name);
        return node;
    }

    public function toString() : String {
        return "GenericProfileDataWorkerType: " + this.getName();
    }

    public static function getInstance(node : Node) : GenericProfileDataWorkerType {
        var name : String = DomNodeHelper.getTextNodeValue(node);
        return (cast GenericProfileDataWorkerType.hashMap.get(name) : GenericProfileDataWorkerType);
    }

}

