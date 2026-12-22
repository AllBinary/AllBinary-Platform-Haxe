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
package org.allbinary.business.user.modules.customer.affiliate;

import jre.util.HashMap;
import org.allbinary.business.advertisement.affiliate.sales.AffiliateSales;
import org.allbinary.business.user.modules.User;
import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface;

class AffiliateUser extends User {
    private var affiliateSales : AffiliateSales;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(AffiliateUser);
        if (args.length == 0) {
            super();
            this._newAffiliateUser0();
        }
        else if (args.length == 1) {
            final userHashMap : HashMap<Dynamic, Dynamic> = args[0];
            super(userHashMap);
            this._newAffiliateUser1(userHashMap);
        }
    }

    private function _newAffiliateUser0() : Void {
        this.affiliateSales = new AffiliateSales();
    }

    private function _newAffiliateUser1(userHashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.affiliateSales = new AffiliateSales();
    }

    public override function validateSession(weblisketSession : WeblisketSessionInterface) : Void {
        super.validateSession(weblisketSession);
        this.updateSession(weblisketSession);
    }

    public override function updateSession(weblisketSession : WeblisketSessionInterface) : Void {
        weblisketSession.setStoreName(this.getPermissions());
    }

    public override function isSessionValid() : Null<Bool> {
        return this.affiliateSales.isValid();
    }

}

