const { ApplicationService } = require("@sap/cds");
const { module } = require("@sap/cds/lib/compile/resolve");
const { predicate, INSERT } = require("@sap/cds/lib/ql/cds-ql");
const { format } = require("@sap/cds/lib/utils/cds-utils");

module.exports=class AttachmentHandler extends cds.ApplicationService {
    init(){
        const{BoardGames,Files} =this.entities;

        this.on('CREATE',Files,async(requestAnimationFrame,next)=>{
            const chunks=[];
            for await (const chunk of req.data.content) chunks.push(chunk);

            const buffer=Buffer.concat(chunks)
            const rows=await readxlsxFile(buffer);
            const [header,...body] =rows;
            
            const entries=body.map(([name,price,predicate,players,playTimeMinutes,ageRating])=>({
                name,
                price: Number(price)*2,
                players,
                playTimeMinutes:Number(playTimeMinutes),
                ageRating

            }))
            // console.log(entries)
            for (const entry of entries) await INSERT.into(BoardGames).entries(entry);
            return next();
        })
return super.init()
    }

}