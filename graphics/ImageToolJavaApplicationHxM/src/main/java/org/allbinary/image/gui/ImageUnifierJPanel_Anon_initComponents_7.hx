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
package org.allbinary.image.gui;

//import java.awt.image.BufferedImage;
import jre.io.File;
//import javax.swing.DefaultListModel;
//import javax.swing.ImageIcon;
//import javax.swing.Icon;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileWrapperUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.media.image.ImageUnifierCell;
import org.allbinary.media.image.ImageUnifierProperties;
import org.allbinary.media.image.ImageUnifierUtil;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.media.image.ImagesRatioUtil;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import java.awt.event.KeyAdapter;
import jre.awt.event.KeyEvent;
//import java.beans.PropertyChangeEvent;
//import java.beans.PropertyChangeListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class ImageUnifierJPanel_Anon_initComponents_7 extends KeyAdapter {
    public var jouter : ImageUnifierJPanel;
    public function new(jouter : ImageUnifierJPanel) {
        super();
        this.jouter = jouter;
    }

    public function keyPressed(evt : KeyEvent) : Void {
        jouter.columnsJTextFieldKeyPressed(evt);
    }

    public function keyTyped(evt : KeyEvent) : Void {
        jouter.columnsJTextFieldKeyTyped(evt);
    }

}

