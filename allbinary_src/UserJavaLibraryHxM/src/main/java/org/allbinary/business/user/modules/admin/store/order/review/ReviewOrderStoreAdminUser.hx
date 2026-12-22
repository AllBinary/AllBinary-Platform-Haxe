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
package org.allbinary.business.user.modules.admin.store.order.review;

import jre.util.HashMap;
import org.allbinary.business.user.modules.User;
import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface;

class ReviewOrderStoreAdminUser extends User {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(ReviewOrderStoreAdminUser);
        if (args.length == 0) {
            super();
            this._newReviewOrderStoreAdminUser0();
        }
        else if (args.length == 1) {
            final userHashMap : HashMap<Dynamic, Dynamic> = args[0];
            super(userHashMap);
            this._newReviewOrderStoreAdminUser1(userHashMap);
        }
    }

    private function _newReviewOrderStoreAdminUser0() : Void {
    }

    private function _newReviewOrderStoreAdminUser1(userHashMap : HashMap<Dynamic, Dynamic>) : Void {
    }

    public override function validateSession(weblisketSession : WeblisketSessionInterface) : Void {
        super.validateSession(weblisketSession);
        this.updateSession(weblisketSession);
    }

    public override function updateSession(weblisketSession : WeblisketSessionInterface) : Void {
        weblisketSession.setStoreName(this.getPermissions());
    }

}

