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
package org.allbinary.business.user.modules.customer.subscriber;

import jre.util.HashMap;
import org.allbinary.business.user.modules.User;
import org.allbinary.business.user.subscription.Subscription;
import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface;

class SubscriberUser extends User {
    private var subscription : Subscription;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(SubscriberUser);
        if (args.length == 0) {
            super();
            this._newSubscriberUser0();
        }
        else if (args.length == 1) {
            final userHashMap : HashMap<Dynamic, Dynamic> = args[0];
            super(userHashMap);
            this._newSubscriberUser1(userHashMap);
        }
    }

    private function _newSubscriberUser0() : Void {
        this.subscription = new Subscription();
    }

    private function _newSubscriberUser1(userHashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.subscription = new Subscription();
    }

    public override function validateSession(weblisketSession : WeblisketSessionInterface) : Void {
        super.validateSession(weblisketSession);
        this.updateSession(weblisketSession);
    }

    public override function updateSession(weblisketSession : WeblisketSessionInterface) : Void {
        weblisketSession.setStoreName(this.getPermissions());
    }

    public override function isSessionValid() : Null<Bool> {
        return this.subscription.isSubscribed();
    }

}

