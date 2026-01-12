--altough tags can be any value, i usually use the following format: '[insertTagHere]'

--looks for the specified tag in the given table
function Tags_searchTag(tag, table)

    local found = false

    --loops over the table comparing each address to the given tag
    for i=1, #table do

        if table[i] == tag then

            found = true
            
            break --breaks the loop after finding the tag

        end

    end

    --if the table has the specified tag then 'found' is true
    return found

end