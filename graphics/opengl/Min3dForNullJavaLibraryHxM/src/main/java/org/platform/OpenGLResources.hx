// Generated Code Do Not Modify
package org.platform;

import jre.io.InputStream;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLResources;
    private static function get_instance() : OpenGLResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLResources
    #else
    private static final instance : OpenGLResources = new OpenGLResources()
    #end
    ;
    public static function getInstance() : OpenGLResources {
        return OpenGLResources.instance;
    }

    public function init() : Void {
    }

    public function isExcluded(name : String) : Bool {
        throw new jre.lang.JavaException();
    }

    public function getIdentifier(name : String, defType : String, defPackage : String) : Int {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function openRawResource(id : Int) : InputStream {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function openRawResourceFromName(resourceName : String) : InputStream {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getResourceAsStream(resourceName : String) : InputStream {
        throw new jre.lang.JavaException();
    }

    public function getPackageName() : String {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

