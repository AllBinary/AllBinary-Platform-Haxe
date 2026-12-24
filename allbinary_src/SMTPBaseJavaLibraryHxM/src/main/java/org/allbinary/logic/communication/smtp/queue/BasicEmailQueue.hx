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

//import javax.mail.Transport;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.smtp.EmailInterface;
import org.allbinary.logic.util.queue.BasicQueue;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicEmailQueue extends BasicQueue implements EmailQueueInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicEmailQueue();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instance : BasicEmailQueue;
    private static function get_instance() : BasicEmailQueue { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicEmailQueue
    #else
    private static final instance : BasicEmailQueue = new BasicEmailQueue()
    #end
    ;
    private static var basicEmailQueue : BasicEmailQueue = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }

    // synchronized
    public static function getInstance() : BasicEmailQueue {
        if (BasicEmailQueue.basicEmailQueue == null) {
            BasicEmailQueue.basicEmailQueue = new BasicEmailQueue();
        }
        return BasicEmailQueue.basicEmailQueue;
    }

    public override function offer(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], EmailInterface))) {
            return this.offer_EmailInterface(args[0]);
        }
        return super.offer(...args);
    }

    // throws Exception
    // synchronized
    public function offer_EmailInterface(emailInterface : EmailInterface) : Bool {
        this.offer_Any((cast emailInterface : Any));
        this.post(emailInterface);
        return true;
    }

    public override function remove(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], EmailInterface))) {
            this.remove_EmailInterface(args[0]);
            return null;
        }
        if (args.length == 0) {
            return this.remove_();
        }
        return super.remove(...args);
    }

    // synchronized
    private function remove_EmailInterface(emailInterface : EmailInterface) : Void {
        this.remove_Any((cast emailInterface : Any));
    }

    // synchronized
    public function remove_() : EmailInterface {
        return null;
    }

    // throws Exception
    // synchronized
    private function post(emailInterface : EmailInterface) : Void {
        if (this.send(emailInterface)) {
            this.remove_EmailInterface(emailInterface);
            this.processAllUnsent();
        }
    }

    // throws Exception
    // synchronized
    public function processAllUnsent() : Void {
        final size : Int = queueVector.size();
        for (index in 0...size) {
            var emailInterface : EmailInterface = (cast queueVector.get(index) : EmailInterface);
            if (this.send(emailInterface)) {
                this.remove_EmailInterface(emailInterface);
                this.processAllUnsent();
            }
        }
    }

    // synchronized
    private function send(emailInterface : EmailInterface) : Bool {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
                this.logUtil.putF("Sending: " + emailInterface.log(), this, "send");
            }
            Transport.send(emailInterface.getMimeMessage());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
                this.logUtil.putF("Email Send Debug: " + emailInterface.getDebugInfo(), this, "send");
            }
            return true;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
                this.logUtil.put("Failed Email Send Debug: " + emailInterface.getDebugInfo(), this, "send", e);
            }
            return false;
        }
    }

}

