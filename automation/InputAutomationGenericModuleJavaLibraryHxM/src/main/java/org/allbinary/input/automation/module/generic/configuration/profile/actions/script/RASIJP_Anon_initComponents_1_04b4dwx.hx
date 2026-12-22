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
package org.allbinary.input.automation.module.generic.configuration.profile.actions.script;

import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface;
import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction;
import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel;
import org.allbinary.logic.communication.log.LogUtil;
//import java.awt.GridLayout;
//import java.awt.Panel;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JButton;

@:allow(org.allbinary.input.automation.module.generic.configuration.profile.actions.script) class RASIJP_Anon_initComponents_1_04b4dwx implements ActionListener {
    public var jouter : RemoveActionScriptItemJPanel;
    public function new(jouter : RemoveActionScriptItemJPanel) {
        this.jouter = jouter;
    }

    public function actionPerformed(evt : ActionEvent) : Void {
        jouter.removeJButtonActionPerformed(evt);
    }

}

