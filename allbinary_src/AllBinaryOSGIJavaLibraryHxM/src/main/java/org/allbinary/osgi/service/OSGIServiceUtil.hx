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
package org.allbinary.osgi.service;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.StdUtil;
import org.osgi.framework.BundleContext;
import org.osgi.framework.ServiceReference;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.osgi.OSGIServiceInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OSGIServiceUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OSGIServiceUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OSGIServiceUtil;
    private static function get_instance() : OSGIServiceUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OSGIServiceUtil
    #else
    private static final instance : OSGIServiceUtil = new OSGIServiceUtil()
    #end
    ;
    public static function getInstance() : OSGIServiceUtil {
        return OSGIServiceUtil.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function getServicesObjectVector(bundleContext : BundleContext, serviceReferences : haxe.ds.Vector<ServiceReference>) : BasicArrayList {
        final vector : BasicArrayList = new BasicArrayListD();
        if (serviceReferences != null) {
            final size : Int = serviceReferences.length;
            this.logUtil.putF("Service References: " + size, this, "getServicesObjectVector");
            for (index in 0...size) {
                var serviceReference : ServiceReference = serviceReferences[index];
                if (serviceReference != null) {
                    final osgiServiceInterface : OSGIServiceInterface = (cast bundleContext.getService(serviceReference) : OSGIServiceInterface);
                    if (osgiServiceInterface == null) {
                        throw new jre.lang.JavaException("No Service For Reference");
                    }
                    vector.add(osgiServiceInterface);
                }
            }
        }
        return vector;
    }

}

