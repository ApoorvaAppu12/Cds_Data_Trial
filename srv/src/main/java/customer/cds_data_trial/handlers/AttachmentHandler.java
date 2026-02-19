package customer.cds_data_trial.handlers;

import com.sap.cds.CdsData;
import com.sap.cds.ql.ElementRef;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;
import com.sap.cds.services.handler.annotations.After;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.On;

import org.springframework.stereotype.Component;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import com.sap.cds.ql.Insert;
import com.sap.cds.reflect.CdsService;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import cds.gen.boardgameshandler.BoardGamesHandler;
import cds.gen.boardgameshandler.BoardGamesHandler_;
import cds.gen.boardgameshandler.Files_;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Component
@ServiceName(BoardGamesHandler_.CDS_NAME)
public class AttachmentHandler implements EventHandler {

    private static final Logger logger = LoggerFactory.getLogger(AttachmentHandler.class);

    @Autowired
    private PersistenceService db;

@After(event = "ACTIVATE", entity = Files_.CDS_NAME)
    @On(event = CqnService.EVENT_READ,entity = Files_.CDS_NAME)
@Transactional
public void handleFileUpload(CdsData file) throws Exception {

    if (!Boolean.TRUE.equals(file.get("IsActiveEntity"))) {
        return; // ignore draft creation
    }

    System.out.println(">>> HANDLER TRIGGERED <<<");

    byte[] bytes = (byte[]) file.get("content");
    if (bytes == null || bytes.length == 0) {
        return;
    }
    InputStream content = new ByteArrayInputStream(bytes);
    Workbook workbook = new XSSFWorkbook(content);
    Sheet sheet = workbook.getSheetAt(0);

    System.out.println("→ Sheet name: " + sheet.getSheetName());
    System.out.println("→ Number of rows: " + sheet.getLastRowNum());

    boolean headerSkipped = false;
    int inserted = 0;

    for (Row row : sheet) {
        if (!headerSkipped) {
            headerSkipped = true;
            continue;
        }

        if (row.getCell(0) == null) continue; // skip empty rows

        try {
            String name = row.getCell(0).getStringCellValue();
            double price = row.getCell(1).getNumericCellValue() * 2;
            String players = row.getCell(3).getStringCellValue();
            int playTimeMinutes = (int) row.getCell(4).getNumericCellValue();
            String ageRating = row.getCell(5).getStringCellValue();

            Map<String, Object> boardGameRow = new HashMap<>();
            boardGameRow.put("name", name);
            boardGameRow.put("price", price);
            boardGameRow.put("players", players);
            boardGameRow.put("playTimeMinutes", playTimeMinutes);
            boardGameRow.put("ageRating", ageRating);

            db.run(Insert.into("BoardGames").entry(boardGameRow));
            inserted++;

            System.out.println("Inserted: " + name + " | price=" + price);
        } catch (Exception e) {
            System.err.println("Row failed: " + e.getMessage());
            // optionally: continue; or throw
        }
    }

    System.out.println("→ Finished. Inserted rows: " + inserted);
    workbook.close();
}
}