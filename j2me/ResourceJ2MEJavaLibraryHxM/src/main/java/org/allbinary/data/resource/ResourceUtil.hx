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
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;

//J2ME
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
            jvalue_instance = new ResourceUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ResourceUtil;
    private static function get_instance() : ResourceUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : ResourceUtil) : ResourceUtil { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : ResourceUtil
    #else
    private static var instance : ResourceUtil = new ResourceUtil()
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

    // throws Exception
    public function getResourceAsStream(resource : String) : InputStream {
        var inputStream : InputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resource);
        if (inputStream == null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 2);
            if (inputStream == null) {
                inputStream = this.getResourceAsStreamAtStart(resource, 1);
                if (inputStream == null) {
                    final stringMaker : StringMaker = new StringMaker();
                    final index : Int = resource.lastIndexOf(String.fromCharCode("/".code));
                    var resourcePath : String = resource.substring(index + 1);
                    inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                    if (inputStream == null) {
                        resourcePath = resource.substring(index);
                        inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                        if (inputStream == null) {
                            final RES : String = "res";
                            resourcePath = Std.string(stringMaker.append(RES).append(resource.substring(index)));
                            inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                            if (inputStream == null) {
                                stringMaker.delete(0, stringMaker.length());
                                resourcePath = Std.string(stringMaker.append("/").append(RES).append(resource.substring(index)));
                                inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                                final COLON : String = CommonSeps.getInstance().COLON;
                                if (inputStream == null) {
                                    stringMaker.delete(0, stringMaker.length());
                                    resourcePath = Std.string(stringMaker.append(RES).append(COLON).append(resource.substring(index)));
                                    inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                                    if (inputStream == null) {
                                        stringMaker.delete(0, stringMaker.length());
                                        resourcePath = Std.string(stringMaker.append(RES).append(COLON).append(resource.substring(index + 1)));
                                        inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                                        if (inputStream == null) {
                                            final RESOURCE_STRING : String = "resource";
                                            stringMaker.delete(0, stringMaker.length());
                                            resourcePath = Std.string(stringMaker.append(RESOURCE_STRING).append(COLON).append(resource.substring(index)));
                                            inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                                            if (inputStream == null) {
                                                stringMaker.delete(0, stringMaker.length());
                                                resourcePath = Std.string(stringMaker.append(RESOURCE_STRING).append(COLON).append(resource.substring(index + 1)));
                                                inputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
                                                if (inputStream == null) {
                                                    stringMaker.delete(0, stringMaker.length());
                                                    throw new jre.lang.JavaException(Std.string(stringMaker.append("Unable to obtain: ").append(resource)));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return inputStream;
    }

    // throws Exception
    private function getResourceAsStreamAtStart(resource : String, startIndex : Int) : InputStream {
        final stringMaker : StringMaker = new StringMaker();
        var index : Int = resource.indexOf(jre.lang.JavaString.text(CommonSeps.getInstance().COLON));
        final resourcePath : String = resource.substring(index + startIndex);
        final inputStream : InputStream = jre.lang.JavaClass.getResourceAsStream(std.Type.getClass(resource), resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        return inputStream;
    }

    public function addResource(resource : String, value : Null<Int>) : Void {
    }

}

