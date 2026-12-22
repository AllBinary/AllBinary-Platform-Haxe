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

@:allow(org.allbinary.input.automation.module.generic.configuration.profile.actions.script) class RemoveActionScriptItemJPanel extends Panel {
    public final logUtil : LogUtil;
    private var genericProfileActionJPanel : GenericProfileActionJPanel;
    private var profileActionScriptConditionInterface : ProfileActionScriptConditionInterface;
    public function new(genericProfileActionJPanel : GenericProfileActionJPanel, profileActionScriptConditionInterface : ProfileActionScriptConditionInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.initComponents();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.profileActionScriptConditionInterface = profileActionScriptConditionInterface;
    }

    private function initComponents() : Void {
        this.removeJButton = new JButton();
        setLayout(new GridLayout());
        this.removeJButton.setText("Remove");
        this.removeJButton.addActionListener(new RASIJP_Anon_initComponents_1_04b4dwx(this));
        add(this.removeJButton);
    }

    private function removeJButtonActionPerformed(evt : ActionEvent) : Void {
        final genericProfileAction : GenericProfileAction = this.genericProfileActionJPanel.getGenericProfileAction();
        if (genericProfileAction == null) {
            this.logUtil.putF("GenericProfileAction was null", this, "removeJButtonActionPerformed");
            return;
        }
        genericProfileAction.getGenericProfileActionScript().removeCondition(this.profileActionScriptConditionInterface);
        this.genericProfileActionJPanel.updateProfileActionUI();
    }

    private var removeJButton : JButton = null;
}

