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
package org.allbinary.logic.communication.smtp.queue;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class EmailQueueFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_emailQueueInterface = (cast BasicEmailQueue.getInstance() : EmailQueueInterface);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_emailQueueInterface : EmailQueueInterface;
    private static function get_emailQueueInterface() : EmailQueueInterface { ensureJavaStaticFields(); return jvalue_emailQueueInterface; }
    private static function set_emailQueueInterface(v : EmailQueueInterface) : EmailQueueInterface { ensureJavaStaticFields(); return jvalue_emailQueueInterface = v; }
    private static var emailQueueInterface(get, set) : EmailQueueInterface
    #else
    private static var emailQueueInterface : EmailQueueInterface = (cast BasicEmailQueue.getInstance() : EmailQueueInterface)
    #end
    ;
    public function new() {
    }

    public static function getInstance() : EmailQueueInterface {
        return EmailQueueFactory.emailQueueInterface;
    }

}

