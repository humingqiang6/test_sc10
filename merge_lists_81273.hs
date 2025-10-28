-- Function to merge two lists in Haskell
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Alternative implementation with explicit recursion
mergeListsRecursive :: [a] -> [a] -> [a]
mergeListsRecursive [] ys = ys
mergeListsRecursive (x:xs) ys = x : mergeListsRecursive xs ys

-- Example usage:
-- mergeLists [1,2,3] [4,5,6] returns [1,2,3,4,5,6]
-- mergeLists "hello" "world" returns "helloworld"