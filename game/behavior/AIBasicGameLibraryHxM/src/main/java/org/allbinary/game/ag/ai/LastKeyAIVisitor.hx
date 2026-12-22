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
package org.allbinary.game.ag.ai;

import org.allbinary.game.ai.BasicAI;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.util.visitor.Visitor;
import org.allbinary.string.CommonStrings;

class LastKeyAIVisitor extends Visitor {
    public final logUtil : LogUtil;
    private final TRUE : Null<Bool>;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.TRUE = BooleanFactory.getInstance().TRUE;
    }

    public override function visit_Any(anyType : Any) : Any {
        try {
            var basicAI : BasicAI = (cast anyType : BasicAI);
            var key : Int = basicAI.getLastKey();
            if (key != -1) {
                basicAI.processKeyAI(key);
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
        }
        return this.TRUE;
    }

}

