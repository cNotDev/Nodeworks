--this file is to manage all other templates

Nodeworks.templates = {}

local list = {
    'dataPage',
}

--local template = function() end

for i, entry in ipairs(list) do

    Terminal.print('loading template file "'..entry..'"')

    require(root..'mainCode/nodeworks/templates/'..entry)

    --Nodeworks.templates[entry] = template

end