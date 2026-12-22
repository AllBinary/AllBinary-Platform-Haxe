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
package org.allbinary.business.user.modules.admin.store.web.workflow.editor;

import jre.util.HashMap;
import org.allbinary.business.user.UserFactoryInterface;
import org.allbinary.business.user.UserInterface;

class WorkflowEditorWebStoreAdminUserFactory implements UserFactoryInterface {
    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.getInstanceFor_();
        }
        if (args.length == 1) {
            return this.getInstanceFor_HashMap(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_() : UserInterface {
        return new WorkflowEditorWebStoreAdminUser();
    }

    // throws Exception
    public function getInstanceFor_HashMap(hashMap : HashMap<Dynamic, Dynamic>) : UserInterface {
        return new WorkflowEditorWebStoreAdminUser(hashMap);
    }

}

