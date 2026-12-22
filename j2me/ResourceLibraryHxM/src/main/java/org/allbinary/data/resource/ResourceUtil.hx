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
package org.allbinary.data.resource;

import jre.io.InputStream;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;

//J2SE - J2ME
#if cpp
@:cppFileCode('#include <mutex>')
#end
class ResourceUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_classLoader = NullUtil.getInstance().NULL_OBJECT;
            jvalue_instance = new ResourceUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_classLoader : Any;
    private static function get_classLoader() : Any { ensureJavaStaticFields(); return jvalue_classLoader; }
    private static function set_classLoader(v : Any) : Any { ensureJavaStaticFields(); return jvalue_classLoader = v; }
    private static var classLoader(get, set) : Any
    #else
    private static var classLoader : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    #if cpp
    private static var jvalue_instance : ResourceUtil;
    private static function get_instance() : ResourceUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ResourceUtil
    #else
    private static final instance : ResourceUtil = new ResourceUtil()
    #end
    ;
    public static function getInstance() : ResourceUtil {
        return ResourceUtil.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    public function setLoadingPaths(path : String, ext : String) : Void {
        this.logUtil.putF(CommonStrings.getInstance().NOT_IMPLEMENTED, this, "setLoadingPaths");
    }

    public function setClassLoader(classLoader : ClassLoader) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append("Resource Loader: ").append(std.Type.getClassName(std.Type.getClass(classLoader)))), this, "setClassLoader");
        ResourceUtil.classLoader = classLoader;
    }

    // throws Exception
    public function getResourceAsStream(resource : String) : InputStream {
        var inputStream : InputStream = this.getResourceAsStreamAtStart(resource, 2);
        if (inputStream == null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 1);
            if (inputStream == null) {
                throw new jre.lang.JavaException(Std.string(new StringMaker().append("Unable to obtain: ").append(resource)));
            }
        }
        return inputStream;
    }

    // throws Exception
    private function getResourceAsStreamAtStart(resource : String, startIndex : Int) : InputStream {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        final index : Int = resource.indexOf(jre.lang.JavaString.text(commonSeps.COLON));
        final resourcePath : String = resource.substring(index + startIndex);
        var inputStream : InputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        final classLoader : ClassLoader = (cast ResourceUtil.classLoader : ClassLoader);
        inputStream = classLoader.getResourceAsStream(resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        inputStream = Thread.currentThread().getContextClassLoader().getResourceAsStream(resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        return inputStream;
    }

    public function addResource(resource : String, value : Null<Int>) : Void {
    }

}

