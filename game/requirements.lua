requireTree = {}

--"require (root..'[path to file]')"
require (root..'controls')
require (root..'loadStuff')
require (root..'mainCode/koranike/koranike')

for i, req in ipairs(requireTree) do

    req()

end