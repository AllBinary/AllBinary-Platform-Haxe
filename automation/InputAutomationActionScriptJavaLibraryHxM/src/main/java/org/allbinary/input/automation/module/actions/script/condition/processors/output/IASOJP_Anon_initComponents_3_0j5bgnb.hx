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
package org.allbinary.input.automation.module.actions.script.condition.processors.output;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import javax.swing.DefaultListModel;
import org.allbinary.input.media.image.InputImageType;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.Insets;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.AbstractListModel;
//import javax.swing.BorderFactory;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.input.automation.module.actions.script.condition.processors.output) class IASOJP_Anon_initComponents_3_0j5bgnb extends AbstractListModel {
    public function new() {
        super();
        this.strings = haxe.ds.Vector.fromArrayCopy(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"]);
    }

    public var strings : haxe.ds.Vector<String>;
    public function getSize() : Int {
        return strings.length;
    }

    public function getElementAt(i : Int) : Any {
        return strings[i];
    }

}

