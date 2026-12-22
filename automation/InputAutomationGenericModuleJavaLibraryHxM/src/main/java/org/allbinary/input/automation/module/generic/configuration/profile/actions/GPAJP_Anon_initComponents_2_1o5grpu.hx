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
package org.allbinary.input.automation.module.generic.configuration.profile.actions;

import org.allbinary.input.automation.module.DefaultListModelHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.event.ListSelectionEvent;
//import javax.swing.event.ListSelectionListener;

@:allow(org.allbinary.input.automation.module.generic.configuration.profile.actions) class GPAJP_Anon_initComponents_2_1o5grpu implements ListSelectionListener {
    public var jouter : GenericProfileActionsJPanel;
    public function new(jouter : GenericProfileActionsJPanel) {
        this.jouter = jouter;
    }

    public function valueChanged(evt : ListSelectionEvent) : Void {
        jouter.genericProfileActionsJListValueChanged(evt);
    }

}

