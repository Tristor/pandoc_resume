-- Hugo-specific resume transformations.

function Pandoc(doc)
    local blocks = doc.blocks

    -- Remove the document title; Hugo supplies its own.
    if #blocks > 0
        and blocks[1].t == "Header"
        and blocks[1].level == 1 then
        blocks:remove(1)
    end

    -- Remove the final contact information block.
    -- Fail generation if the expected structure changes,
    -- rather than risk publishing private information.
    if #blocks == 0
        or blocks[#blocks].t ~= "BlockQuote" then
        error("Expected contact information block at end of resume")
    end

    blocks:remove(#blocks)

    doc.blocks = blocks
    return doc
end

function Table(tbl)
    -- Remove explicit column widths and let CSS handle layout.
    tbl.colspecs = tbl.colspecs:map(function(colspec)
        return {colspec[1], nil}
    end)

    return tbl
end