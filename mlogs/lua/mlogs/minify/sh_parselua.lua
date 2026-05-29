--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/minify/sh_parselua.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:3: in main chunk
]]

local function lookupify(tb)
	for _, v in pairs(tb) do
		tb[v] = true
	end

	return tb
end

local function CountTable(tb)
	return table.Count(tb)
end

local WhiteChars = lookupify{' ', '\n', '\t', '\r'}

local EscapeLookup = {
	['\r'] = '\\r',
	['\n'] = '\\n',
	['\t'] = '\\t',
	['"'] = '\\"',
	["'"] = "\\'"
}

local LowerChars = lookupify{'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z'}
local UpperChars = lookupify{'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'}
local Digits = lookupify{'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'}
local HexDigits = lookupify{'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'a', 'B', 'b', 'C', 'c', 'D', 'd', 'E', 'e', 'F', 'f'}
local Symbols = lookupify{'+', '-', '*', '/', '^', '%', ',', '{', '}', '[', ']', '(', ')', ';', '#'}
local Keywords = lookupify{'and', 'break', 'do', 'else', 'elseif', 'end', 'false', 'for', 'function', 'goto', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat', 'return', 'then', 'true', 'until', 'while'}

local function LexLua(src)
	local tokens = {}

	local st, err = pcall(function()
		local p = 1
		local line = 1
		local char = 1

		local function get()
			local c = src:sub(p, p)

			if c == '\n' then
				char = 1
				line = line + 1
			else
				char = char + 1
			end

			p = p + 1

			return c
		end

		local function peek(n)
			n = n or 0

			return src:sub(p + n, p + n)
		end

		local function consume(chars)
			local c = peek()

			for i = 1, #chars do
				if c == chars:sub(i, i) then return get() end
			end
		end

		local function generateError(err)
			return error(">> :" .. line .. ":" .. char .. ": " .. err, 0)
		end

		local function tryGetLongString()
			local start = p

			if peek() == '[' then
				local equalsCount = 0
				local depth = 1

				while peek(equalsCount + 1) == '=' do
					equalsCount = equalsCount + 1
				end

				if peek(equalsCount + 1) == '[' then
					for _ = 0, equalsCount + 1 do
						get()
					end

					local contentStart = p

					while true do
						if peek() == '' then
							generateError("Expected `]" .. string.rep('=', equalsCount) .. "]` near <eof>.", 3)
						end

						local foundEnd = true

						if peek() == ']' then
							for i = 1, equalsCount do
								if peek(i) ~= '=' then
									foundEnd = false
								end
							end

							if peek(equalsCount + 1) ~= ']' then
								foundEnd = false
							end
						else
							if peek() == '[' then
								local embedded = true

								for i = 1, equalsCount do
									if peek(i) ~= '=' then
										embedded = false
										break
									end
								end

								if peek(equalsCount + 1) == '[' and embedded then
									depth = depth + 1

									for i = 1, (equalsCount + 2) do
										get()
									end
								end
							end

							foundEnd = false
						end

						if foundEnd then
							depth = depth - 1

							if depth == 0 then
								break
							else
								for i = 1, equalsCount + 2 do
									get()
								end
							end
						else
							get()
						end
					end

					local contentString = src:sub(contentStart, p - 1)

					for i = 0, equalsCount + 1 do
						get()
					end

					local longString = src:sub(start, p - 1)

					return contentString, longString
				else
					return nil
				end
			else
				return nil
			end
		end

		while true do
			leading = {}
			local leadingWhite = ''
			local longStr = false

			while true do
				local c = peek()

				if c == '#' and peek(1) == '!' and line == 1 then
					get()
					get()
					leadingWhite = "#!"

					while peek() ~= '\n' and peek() ~= '' do
						leadingWhite = leadingWhite .. get()
					end

					token = {
						Type = 'Comment',
						CommentType = 'Shebang',
						Data = leadingWhite,
						Line = line,
						Char = char
					}

					token.Print = function() return "<" .. (token.Type .. string.rep(' ', 7 - #token.Type)) .. "  " .. (token.Data or '') .. " >" end
					leadingWhite = ""
					table.insert(leading, token)
				end

				if c == ' ' or c == '\t' then
					local c2 = get()

					table.insert(leading, {
						Type = 'Whitespace',
						Line = line,
						Char = char,
						Data = c2
					})
				elseif c == '\n' or c == '\r' then
					local nl = get()

					if leadingWhite ~= "" then
						local token = {
							Type = 'Comment',
							CommentType = longStr and 'LongComment' or 'Comment',
							Data = leadingWhite,
							Line = line,
							Char = char
						}

						token.Print = function() return "<" .. (token.Type .. string.rep(' ', 7 - #token.Type)) .. "  " .. (token.Data or '') .. " >" end
						table.insert(leading, token)
						leadingWhite = ""
					end

					table.insert(leading, {
						Type = 'Whitespace',
						Line = line,
						Char = char,
						Data = nl
					})
				elseif c == '-' and peek(1) == '-' then
					get()
					get()
					leadingWhite = leadingWhite .. '--'
					local _, wholeText = tryGetLongString()

					if wholeText then
						leadingWhite = leadingWhite .. wholeText
						longStr = true
					else
						while peek() ~= '\n' and peek() ~= '' do
							leadingWhite = leadingWhite .. get()
						end
					end
				else
					break
				end
			end

			if leadingWhite ~= "" then
				local token = {
					Type = 'Comment',
					CommentType = longStr and 'LongComment' or 'Comment',
					Data = leadingWhite,
					Line = line,
					Char = char
				}

				token.Print = function() return "<" .. (token.Type .. string.rep(' ', 7 - #token.Type)) .. "  " .. (token.Data or '') .. " >" end
				table.insert(leading, token)
			end

			local thisLine = line
			local thisChar = char
			local errorAt = ":" .. line .. ":" .. char .. ":> "
			local c = peek()
			local toEmit = nil

			if c == '' then
				toEmit = {
					Type = 'Eof'
				}
			elseif UpperChars[c] or LowerChars[c] or c == '_' then
				local start = p
				repeat
					get()
					c = peek()
				until not (UpperChars[c] or LowerChars[c] or Digits[c] or c == '_')
				local dat = src:sub(start, p - 1)

				if Keywords[dat] then
					toEmit = {
						Type = 'Keyword',
						Data = dat
					}
				else
					toEmit = {
						Type = 'Ident',
						Data = dat
					}
				end
			elseif Digits[c] or (peek() == '.' and Digits[peek(1)]) then
				local start = p

				if c == '0' and peek(1) == 'x' then
					get()
					get()

					while HexDigits[peek()] do
						get()
					end

					if consume('Pp') then
						consume('+-')

						while Digits[peek()] do
							get()
						end
					end
				else
					while Digits[peek()] do
						get()
					end

					if consume('.') then
						while Digits[peek()] do
							get()
						end
					end

					if consume('Ee') then
						consume('+-')

						while Digits[peek()] do
							get()
						end
					end
				end

				toEmit = {
					Type = 'Number',
					Data = src:sub(start, p - 1)
				}
			elseif c == '\'' or c == '\"' then
				local start = p
				local delim = get()
				local contentStart = p

				while true do
					local c = get()

					if c == '\\' then
						get()
					elseif c == delim then
						break
					elseif c == '' then
						generateError("Unfinished string near <eof>")
					end
				end

				local content = src:sub(contentStart, p - 2)
				local constant = src:sub(start, p - 1)

				toEmit = {
					Type = 'String',
					Data = constant,
					Constant = content
				}
			elseif c == '[' then
				local content, wholetext = tryGetLongString()

				if wholetext then
					toEmit = {
						Type = 'String',
						Data = wholetext,
						Constant = content
					}
				else
					get()

					toEmit = {
						Type = 'Symbol',
						Data = '['
					}
				end
			elseif consume('>=<') then
				if consume('=') then
					toEmit = {
						Type = 'Symbol',
						Data = c .. '='
					}
				else
					toEmit = {
						Type = 'Symbol',
						Data = c
					}
				end
			elseif consume('~') then
				if consume('=') then
					toEmit = {
						Type = 'Symbol',
						Data = '~='
					}
				else
					generateError("Unexpected symbol `~` in source.", 2)
				end
			elseif consume('.') then
				if consume('.') then
					if consume('.') then
						toEmit = {
							Type = 'Symbol',
							Data = '...'
						}
					else
						toEmit = {
							Type = 'Symbol',
							Data = '..'
						}
					end
				else
					toEmit = {
						Type = 'Symbol',
						Data = '.'
					}
				end
			elseif consume(':') then
				if consume(':') then
					toEmit = {
						Type = 'Symbol',
						Data = '::'
					}
				else
					toEmit = {
						Type = 'Symbol',
						Data = ':'
					}
				end
			elseif Symbols[c] then
				get()

				toEmit = {
					Type = 'Symbol',
					Data = c
				}
			else
				local contents, all = tryGetLongString()

				if contents then
					toEmit = {
						Type = 'String',
						Data = all,
						Constant = contents
					}
				else
					generateError("Unexpected Symbol `" .. c .. "` in source.", 2)
				end
			end

			toEmit.LeadingWhite = leading
			toEmit.Line = thisLine
			toEmit.Char = thisChar
			toEmit.Print = function() return "<" .. (toEmit.Type .. string.rep(' ', 7 - #toEmit.Type)) .. "  " .. (toEmit.Data or '') .. " >" end
			tokens[#tokens + 1] = toEmit
			if toEmit.Type == 'Eof' then break end
		end
	end)

	if not st then return false, err end
	local tok = {}
	local savedP = {}
	local p = 1

	function tok:getp()
		return p
	end

	function tok:setp(n)
		p = n
	end

	function tok:getTokenList()
		return tokens
	end

	function tok:Peek(n)
		n = n or 0

		return tokens[math.min(#tokens, p + n)]
	end

	function tok:Get()
		local t = tokens[p]
		p = math.min(p + 1, #tokens)

		return t
	end

	function tok:Is(t)
		return tok:Peek().Type == t
	end

	function tok:Save()
		savedP[#savedP + 1] = p
	end

	function tok:Commit()
		savedP[#savedP] = nil
	end

	function tok:Restore()
		p = savedP[#savedP]
		savedP[#savedP] = nil
	end

	function tok:ConsumeSymbol(symb)
		local t = self:Peek()

		if t.Type == 'Symbol' then
			if symb then
				if t.Data == symb then
					self:Get()

					return true
				else
					return nil
				end
			else
				self:Get()

				return t
			end
		else
			return nil
		end
	end

	function tok:ConsumeKeyword(kw)
		local t = self:Peek()

		if t.Type == 'Keyword' and t.Data == kw then
			self:Get()

			return true
		else
			return nil
		end
	end

	function tok:IsKeyword(kw)
		local t = tok:Peek()

		return t.Type == 'Keyword' and t.Data == kw
	end

	function tok:IsSymbol(s)
		local t = tok:Peek()

		return t.Type == 'Symbol' and t.Data == s
	end

	function tok:IsEof()
		return tok:Peek().Type == 'Eof'
	end

	return true, tok
end

local function ParseLua(src)
	local st, tok

	if type(src) ~= 'table' then
		st, tok = LexLua(src)
	else
		st, tok = true, src
	end

	if not st then return false, tok end

	local function GenerateError(msg)
		local err = ">> :" .. tok:Peek().Line .. ":" .. tok:Peek().Char .. ": " .. msg .. "\n"
		local lineNum = 0

		if type(src) == 'string' then
			for line in src:gmatch("[^\n]*\n?") do
				if line:sub(-1, -1) == '\n' then
					line = line:sub(1, -2)
				end

				lineNum = lineNum + 1

				if lineNum == tok:Peek().Line then
					err = err .. ">> `" .. line:gsub('\t', '    ') .. "`\n"

					for i = 1, tok:Peek().Char do
						local c = line:sub(i, i)

						if c == '\t' then
							err = err .. '    '
						else
							err = err .. ' '
						end
					end

					err = err .. "   ^^^^"
					break
				end
			end
		end

		return err
	end

	local VarUid = 0
	local GlobalVarGetMap = {}

	local VarDigits = {'_', 'a', 'b', 'c', 'd'}

	local function CreateScope(parent)
		local scope = {}
		scope.Parent = parent
		scope.LocalList = {}
		scope.LocalMap = {}

		function scope:ObfuscateVariables()
			for _, var in pairs(scope.LocalList) do
				local id = ""
				repeat
					local chars = "QWERTYUIOPASDFGHJKLZXCVBNMqwertyuioplkjhgfdsazxcvbnm_"
					local chars2 = "QWERTYUIOPASDFGHJKLZXCVBNMqwertyuioplkjhgfdsazxcvbnm_1234567890"
					local n = math.random(1, #chars)
					id = id .. chars:sub(n, n)

					for i = 1, math.random(0, 20) do
						local n = math.random(1, #chars2)
						id = id .. chars2:sub(n, n)
					end
				until not GlobalVarGetMap[id] and not parent:GetLocal(id) and not scope.LocalMap[id]
				var.Name = id
				scope.LocalMap[id] = var
			end
		end

		function scope:RenameVariable(old, newName)
			if type(old) == "table" then
				old = old.Name
			end

			for _, var in pairs(scope.LocalList) do
				if var.Name == old then
					var.Name = newName
					scope.LocalMap[newName] = var
				end
			end
		end

		function scope:GetLocal(name)
			local my = scope.LocalMap[name]
			if my then return my end

			if scope.Parent then
				local par = scope.Parent:GetLocal(name)
				if par then return par end
			end

			return nil
		end

		function scope:CreateLocal(name)
			local my = {}
			my.Scope = scope
			my.Name = name
			my.CanRename = true
			scope.LocalList[#scope.LocalList + 1] = my
			scope.LocalMap[name] = my

			return my
		end

		scope.Print = function() return "<Scope>" end

		return scope
	end

	local ParseExpr
	local ParseStatementList

	local function getWSAndComments()
		while tok:Peek().Type == "Whitespace" and tok:Peek().Type == "Comment" do
			tok:Get()
		end
	end

	local function ParseFunctionArgsAndBody(scope)
		local ParseSimpleExpr, ParseSubExpr, ParsePrimaryExpr, ParseSuffixedExpr
		local funcScope = CreateScope(scope)
		if not tok:ConsumeSymbol('(') then return false, GenerateError("`(` expected.") end
		local argList = {}
		local isVarArg = false

		while not tok:ConsumeSymbol(')') do
			if tok:Is('Ident') then
				local arg = funcScope:CreateLocal(tok:Get().Data)
				argList[#argList + 1] = arg

				if not tok:ConsumeSymbol(',') then
					if tok:ConsumeSymbol(')') then
						break
					else
						return false, GenerateError("`)` expected.")
					end
				end
			elseif tok:ConsumeSymbol('...') then
				isVarArg = true
				if not tok:ConsumeSymbol(')') then return false, GenerateError("`...` must be the last argument of a function.") end
				break
			else
				return false, GenerateError("Argument name or `...` expected")
			end
		end

		local st, body = ParseStatementList(funcScope)
		if not st then return false, body end
		if not tok:ConsumeKeyword('end') then return false, GenerateError("`end` expected after function body") end
		local nodeFunc = {}
		nodeFunc.AstType = 'Function'
		nodeFunc.Scope = funcScope
		nodeFunc.Arguments = argList
		nodeFunc.Body = body
		nodeFunc.VarArg = isVarArg

		return true, nodeFunc
	end

	function ParsePrimaryExpr(scope)
		if tok:ConsumeSymbol('(') then
			local st, ex = ParseExpr(scope)
			if not st then return false, ex end
			if not tok:ConsumeSymbol(')') then return false, GenerateError("`)` Expected.") end
			ex.ParenCount = (ex.ParenCount or 0) + 1

			return true, ex
		elseif tok:Is('Ident') then
			local id = tok:Get()
			local var = scope:GetLocal(id.Data)

			if not var then
				GlobalVarGetMap[id.Data] = true
			end

			local nodePrimExp = {}
			nodePrimExp.AstType = 'VarExpr'
			nodePrimExp.Name = id.Data
			nodePrimExp.Local = var

			return true, nodePrimExp
		else
			return false, GenerateError("primary expression expected")
		end
	end

	function ParseSuffixedExpr(scope, onlyDotColon)
		local st, prim = ParsePrimaryExpr(scope)
		if not st then return false, prim end

		while true do
			if tok:IsSymbol('.') or tok:IsSymbol(':') then
				local symb = tok:Get().Data
				if not tok:Is('Ident') then return false, GenerateError("<Ident> expected.") end
				local id = tok:Get()
				local nodeIndex = {}
				nodeIndex.AstType = 'MemberExpr'
				nodeIndex.Base = prim
				nodeIndex.Indexer = symb
				nodeIndex.Ident = id
				prim = nodeIndex
			elseif not onlyDotColon and tok:ConsumeSymbol('[') then
				local st, ex = ParseExpr(scope)
				if not st then return false, ex end
				if not tok:ConsumeSymbol(']') then return false, GenerateError("`]` expected.") end
				local nodeIndex = {}
				nodeIndex.AstType = 'IndexExpr'
				nodeIndex.Base = prim
				nodeIndex.Index = ex
				prim = nodeIndex
			elseif not onlyDotColon and tok:ConsumeSymbol('(') then
				local args = {}

				while not tok:ConsumeSymbol(')') do
					local st, ex = ParseExpr(scope)
					if not st then return false, ex end
					args[#args + 1] = ex

					if not tok:ConsumeSymbol(',') then
						if tok:ConsumeSymbol(')') then
							break
						else
							return false, GenerateError("`)` Expected.")
						end
					end
				end

				local nodeCall = {}
				nodeCall.AstType = 'CallExpr'
				nodeCall.Base = prim
				nodeCall.Arguments = args
				prim = nodeCall
			elseif not onlyDotColon and tok:Is('String') then
				local nodeCall = {}
				nodeCall.AstType = 'StringCallExpr'
				nodeCall.Base = prim

				nodeCall.Arguments = {tok:Get()}

				prim = nodeCall
			elseif not onlyDotColon and tok:IsSymbol('{') then
				local st, ex = ParseSimpleExpr(scope)
				if not st then return false, ex end
				local nodeCall = {}
				nodeCall.AstType = 'TableCallExpr'
				nodeCall.Base = prim

				nodeCall.Arguments = {ex}

				prim = nodeCall
			else
				break
			end
		end

		return true, prim
	end

	function ParseSimpleExpr(scope)
		if tok:Is('Number') then
			local nodeNum = {}
			nodeNum.AstType = 'NumberExpr'
			nodeNum.Value = tok:Get()

			return true, nodeNum
		elseif tok:Is('String') then
			local nodeStr = {}
			nodeStr.AstType = 'StringExpr'
			nodeStr.Value = tok:Get()

			return true, nodeStr
		elseif tok:ConsumeKeyword('nil') then
			local nodeNil = {}
			nodeNil.AstType = 'NilExpr'

			return true, nodeNil
		elseif tok:IsKeyword('false') or tok:IsKeyword('true') then
			local nodeBoolean = {}
			nodeBoolean.AstType = 'BooleanExpr'
			nodeBoolean.Value = (tok:Get().Data == 'true')

			return true, nodeBoolean
		elseif tok:ConsumeSymbol('...') then
			local nodeDots = {}
			nodeDots.AstType = 'DotsExpr'

			return true, nodeDots
		elseif tok:ConsumeSymbol('{') then
			local v = {}
			v.AstType = 'ConstructorExpr'
			v.EntryList = {}

			while true do
				if tok:IsSymbol('[') then
					tok:Get()
					local st, key = ParseExpr(scope)
					if not st then return false, GenerateError("Key Expression Expected") end
					if not tok:ConsumeSymbol(']') then return false, GenerateError("`]` Expected") end
					if not tok:ConsumeSymbol('=') then return false, GenerateError("`=` Expected") end
					local st, value = ParseExpr(scope)
					if not st then return false, GenerateError("Value Expression Expected") end

					v.EntryList[#v.EntryList + 1] = {
						Type = 'Key';
						Key = key;
						Value = value;
					}
				elseif tok:Is('Ident') then
					local lookahead = tok:Peek(1)

					if lookahead.Type == 'Symbol' and lookahead.Data == '=' then
						local key = tok:Get()
						if not tok:ConsumeSymbol('=') then return false, GenerateError("`=` Expected") end
						local st, value = ParseExpr(scope)
						if not st then return false, GenerateError("Value Expression Expected") end

						v.EntryList[#v.EntryList + 1] = {
							Type = 'KeyString';
							Key = key.Data;
							Value = value;
						}
					else
						local st, value = ParseExpr(scope)
						if not st then return false, GenerateError("Value Exected") end

						v.EntryList[#v.EntryList + 1] = {
							Type = 'Value';
							Value = value;
						}
					end
				elseif tok:ConsumeSymbol('}') then
					break
				else
					local st, value = ParseExpr(scope)

					v.EntryList[#v.EntryList + 1] = {
						Type = 'Value';
						Value = value;
					}

					if not st then return false, GenerateError("Value Expected") end
				end

				if tok:ConsumeSymbol(';') or tok:ConsumeSymbol(',') then
				elseif tok:ConsumeSymbol('}') then
					break
				else
					return false, GenerateError("`}` or table entry Expected")
				end
			end

			return true, v
		elseif tok:ConsumeKeyword('function') then
			local st, func = ParseFunctionArgsAndBody(scope)
			if not st then return false, func end
			func.IsLocal = true

			return true, func
		else
			return ParseSuffixedExpr(scope)
		end
	end

	local unops = lookupify{'-', 'not', '#'}
	local unopprio = 8

	local priority = {
		['+'] = {6, 6};
		['-'] = {6, 6};
		['%'] = {7, 7};
		['/'] = {7, 7};
		['*'] = {7, 7};
		['^'] = {10, 9};
		['..'] = {5, 4};
		['=='] = {3, 3};
		['<'] = {3, 3};
		['<='] = {3, 3};
		['~='] = {3, 3};
		['>'] = {3, 3};
		['>='] = {3, 3};
		['and'] = {2, 2};
		['or'] = {1, 1};
	}

	function ParseSubExpr(scope, level)
		local st, exp

		if unops[tok:Peek().Data] then
			local op = tok:Get().Data
			st, exp = ParseSubExpr(scope, unopprio)
			if not st then return false, exp end
			local nodeEx = {}
			nodeEx.AstType = 'UnopExpr'
			nodeEx.Rhs = exp
			nodeEx.Op = op
			exp = nodeEx
		else
			st, exp = ParseSimpleExpr(scope)
			if not st then return false, exp end
		end

		while true do
			local prio = priority[tok:Peek().Data]

			if prio and prio[1] > level then
				local op = tok:Get().Data
				local st, rhs = ParseSubExpr(scope, prio[2])
				if not st then return false, rhs end
				local nodeEx = {}
				nodeEx.AstType = 'BinopExpr'
				nodeEx.Lhs = exp
				nodeEx.Op = op
				nodeEx.Rhs = rhs
				exp = nodeEx
			else
				break
			end
		end

		return true, exp
	end

	ParseExpr = function(scope) return ParseSubExpr(scope, 0) end

	local function ParseStatement(scope)
		local stat = nil
		getWSAndComments()

		if tok:ConsumeKeyword('if') then
			local nodeIfStat = {}
			nodeIfStat.AstType = 'IfStatement'
			nodeIfStat.Clauses = {}
			repeat
				local st, nodeCond = ParseExpr(scope)
				if not st then return false, nodeCond end
				if not tok:ConsumeKeyword('then') then return false, GenerateError("`then` expected.") end
				local st, nodeBody = ParseStatementList(scope)
				if not st then return false, nodeBody end

				nodeIfStat.Clauses[#nodeIfStat.Clauses + 1] = {
					Condition = nodeCond;
					Body = nodeBody;
				}
			until not tok:ConsumeKeyword('elseif')

			if tok:ConsumeKeyword('else') then
				local st, nodeBody = ParseStatementList(scope)
				if not st then return false, nodeBody end

				nodeIfStat.Clauses[#nodeIfStat.Clauses + 1] = {
					Body = nodeBody;
				}
			end

			if not tok:ConsumeKeyword('end') then return false, GenerateError("`end` expected.") end
			stat = nodeIfStat
		elseif tok:ConsumeKeyword('while') then
			local nodeWhileStat = {}
			nodeWhileStat.AstType = 'WhileStatement'
			local st, nodeCond = ParseExpr(scope)
			if not st then return false, nodeCond end
			if not tok:ConsumeKeyword('do') then return false, GenerateError("`do` expected.") end
			local st, nodeBody = ParseStatementList(scope)
			if not st then return false, nodeBody end
			if not tok:ConsumeKeyword('end') then return false, GenerateError("`end` expected.") end
			nodeWhileStat.Condition = nodeCond
			nodeWhileStat.Body = nodeBody
			stat = nodeWhileStat
		elseif tok:ConsumeKeyword('do') then
			local st, nodeBlock = ParseStatementList(scope)
			if not st then return false, nodeBlock end
			if not tok:ConsumeKeyword('end') then return false, GenerateError("`end` expected.") end
			local nodeDoStat = {}
			nodeDoStat.AstType = 'DoStatement'
			nodeDoStat.Body = nodeBlock
			stat = nodeDoStat
		elseif tok:ConsumeKeyword('for') then
			if not tok:Is('Ident') then return false, GenerateError("<ident> expected.") end
			local baseVarName = tok:Get()

			if tok:ConsumeSymbol('=') then
				local forScope = CreateScope(scope)
				local forVar = forScope:CreateLocal(baseVarName.Data)
				local st, startEx = ParseExpr(scope)
				if not st then return false, startEx end
				if not tok:ConsumeSymbol(',') then return false, GenerateError("`,` Expected") end
				local st, endEx = ParseExpr(scope)
				if not st then return false, endEx end
				local st, stepEx

				if tok:ConsumeSymbol(',') then
					st, stepEx = ParseExpr(scope)
					if not st then return false, stepEx end
				end

				if not tok:ConsumeKeyword('do') then return false, GenerateError("`do` expected") end
				local st, body = ParseStatementList(forScope)
				if not st then return false, body end
				if not tok:ConsumeKeyword('end') then return false, GenerateError("`end` expected") end
				local nodeFor = {}
				nodeFor.AstType = 'NumericForStatement'
				nodeFor.Scope = forScope
				nodeFor.Variable = forVar
				nodeFor.Start = startEx
				nodeFor.End = endEx
				nodeFor.Step = stepEx
				nodeFor.Body = body
				stat = nodeFor
			else
				local forScope = CreateScope(scope)

				local varList = {forScope:CreateLocal(baseVarName.Data)}

				while tok:ConsumeSymbol(',') do
					if not tok:Is('Ident') then return false, GenerateError("for variable expected.") end
					varList[#varList + 1] = forScope:CreateLocal(tok:Get().Data)
				end

				if not tok:ConsumeKeyword('in') then return false, GenerateError("`in` expected.") end
				local generators = {}
				local st, firstGenerator = ParseExpr(scope)
				if not st then return false, firstGenerator end
				generators[#generators + 1] = firstGenerator

				while tok:ConsumeSymbol(',') do
					local st, gen = ParseExpr(scope)
					if not st then return false, gen end
					generators[#generators + 1] = gen
				end

				if not tok:ConsumeKeyword('do') then return false, GenerateError("`do` expected.") end
				local st, body = ParseStatementList(forScope)
				if not st then return false, body end
				if not tok:ConsumeKeyword('end') then return false, GenerateError("`end` expected.") end
				local nodeFor = {}
				nodeFor.AstType = 'GenericForStatement'
				nodeFor.Scope = forScope
				nodeFor.VariableList = varList
				nodeFor.Generators = generators
				nodeFor.Body = body
				stat = nodeFor
			end
		elseif tok:ConsumeKeyword('repeat') then
			local st, body = ParseStatementList(scope)
			if not st then return false, body end
			if not tok:ConsumeKeyword('until') then return false, GenerateError("`until` expected.") end
			local st, cond = ParseExpr(body.Scope)
			if not st then return false, cond end
			local nodeRepeat = {}
			nodeRepeat.AstType = 'RepeatStatement'
			nodeRepeat.Condition = cond
			nodeRepeat.Body = body
			stat = nodeRepeat
		elseif tok:ConsumeKeyword('function') then
			if not tok:Is('Ident') then return false, GenerateError("Function name expected") end
			local st, name = ParseSuffixedExpr(scope, true)
			if not st then return false, name end
			local st, func = ParseFunctionArgsAndBody(scope)
			if not st then return false, func end
			func.IsLocal = false
			func.Name = name
			stat = func
		elseif tok:ConsumeKeyword('local') then
			if tok:Is('Ident') then
				local varList = {tok:Get().Data}

				while tok:ConsumeSymbol(',') do
					if not tok:Is('Ident') then return false, GenerateError("local var name expected") end
					varList[#varList + 1] = tok:Get().Data
				end

				local initList = {}

				if tok:ConsumeSymbol('=') then
					repeat
						local st, ex = ParseExpr(scope)
						if not st then return false, ex end
						initList[#initList + 1] = ex
					until not tok:ConsumeSymbol(',')
				end

				for i, v in pairs(varList) do
					varList[i] = scope:CreateLocal(v)
				end

				local nodeLocal = {}
				nodeLocal.AstType = 'LocalStatement'
				nodeLocal.LocalList = varList
				nodeLocal.InitList = initList
				stat = nodeLocal
			elseif tok:ConsumeKeyword('function') then
				if not tok:Is('Ident') then return false, GenerateError("Function name expected") end
				local name = tok:Get().Data
				local localVar = scope:CreateLocal(name)
				local st, func = ParseFunctionArgsAndBody(scope)
				if not st then return false, func end
				func.Name = localVar
				func.IsLocal = true
				stat = func
			else
				return false, GenerateError("local var or function def expected")
			end
		elseif tok:ConsumeSymbol('::') then
			if not tok:Is('Ident') then return false, GenerateError('Label name expected') end
			local label = tok:Get().Data
			if not tok:ConsumeSymbol('::') then return false, GenerateError("`::` expected") end
			local nodeLabel = {}
			nodeLabel.AstType = 'LabelStatement'
			nodeLabel.Label = label
			stat = nodeLabel
		elseif tok:ConsumeKeyword('return') then
			local exList = {}

			if not tok:IsKeyword('end') then
				local st, firstEx = ParseExpr(scope)

				if st then
					exList[1] = firstEx

					while tok:ConsumeSymbol(',') do
						local st, ex = ParseExpr(scope)
						if not st then return false, ex end
						exList[#exList + 1] = ex
					end
				end
			end

			local nodeReturn = {}
			nodeReturn.AstType = 'ReturnStatement'
			nodeReturn.Arguments = exList
			stat = nodeReturn
		elseif tok:ConsumeKeyword('break') then
			local nodeBreak = {}
			nodeBreak.AstType = 'BreakStatement'
			stat = nodeBreak
		elseif tok:ConsumeKeyword('goto') then
			if not tok:Is('Ident') then return false, GenerateError("Label expected") end
			local label = tok:Get().Data
			local nodeGoto = {}
			nodeGoto.AstType = 'GotoStatement'
			nodeGoto.Label = label
			stat = nodeGoto
		else
			local st, suffixed = ParseSuffixedExpr(scope)
			if not st then return false, suffixed end

			if tok:IsSymbol(',') or tok:IsSymbol('=') then
				if (suffixed.ParenCount or 0) > 0 then return false, GenerateError("Can not assign to parenthesized expression, is not an lvalue") end

				local lhs = {suffixed}

				while tok:ConsumeSymbol(',') do
					local st, lhsPart = ParseSuffixedExpr(scope)
					if not st then return false, lhsPart end
					lhs[#lhs + 1] = lhsPart
				end

				if not tok:ConsumeSymbol('=') then return false, GenerateError("`=` Expected.") end
				local rhs = {}
				local st, firstRhs = ParseExpr(scope)
				if not st then return false, firstRhs end
				rhs[1] = firstRhs

				while tok:ConsumeSymbol(',') do
					local st, rhsPart = ParseExpr(scope)
					if not st then return false, rhsPart end
					rhs[#rhs + 1] = rhsPart
				end

				local nodeAssign = {}
				nodeAssign.AstType = 'AssignmentStatement'
				nodeAssign.Lhs = lhs
				nodeAssign.Rhs = rhs
				stat = nodeAssign
			elseif suffixed.AstType == 'CallExpr' or suffixed.AstType == 'TableCallExpr' or suffixed.AstType == 'StringCallExpr' then
				local nodeCall = {}
				nodeCall.AstType = 'CallStatement'
				nodeCall.Expression = suffixed
				stat = nodeCall
			else
				return false, GenerateError("Assignment Statement Expected")
			end
		end

		stat.HasSemicolon = tok:ConsumeSymbol(';')

		return true, stat
	end

	local statListCloseKeywords = lookupify{'end', 'else', 'elseif', 'until'}

	ParseStatementList = function(scope)
		local nodeStatlist = {}
		nodeStatlist.Scope = CreateScope(scope)
		nodeStatlist.AstType = 'Statlist'
		nodeStatlist.Body = {}

		while not statListCloseKeywords[tok:Peek().Data] and not tok:IsEof() do
			local st, nodeStatement = ParseStatement(nodeStatlist.Scope)
			if not st then return false, nodeStatement end
			nodeStatlist.Body[#nodeStatlist.Body + 1] = nodeStatement
		end

		return true, nodeStatlist
	end

	local function mainfunc()
		local topScope = CreateScope()

		return ParseStatementList(topScope)
	end

	local st, main = mainfunc()

	return st, main
end

local function Format_Mini(ast)
	local formatStatlist, formatExpr
	local count = 0

	local function joinStatementsSafe(a, b, sep)
		if count > 150 then
			count = 0
		end

		sep = sep or ' '
		local aa, bb = a:sub(-1, -1), b:sub(1, 1)

		if UpperChars[aa] or LowerChars[aa] or aa == '_' then
			if not (UpperChars[bb] or LowerChars[bb] or bb == '_' or Digits[bb]) then
				return a .. b
			elseif bb == '(' then
				print("==============>>>", aa, bb)

				return a .. sep .. b
			else
				return a .. sep .. b
			end
		elseif Digits[aa] then
			if bb == '(' then
				return a .. b
			else
				return a .. sep .. b
			end
		elseif aa == '' then
			return a .. b
		else
			if bb == '(' then
				return a .. sep .. b
			else
				return a .. b
			end
		end
	end

	formatExpr = function(expr)
		local out = string.rep('(', expr.ParenCount or 0)

		if expr.AstType == 'VarExpr' then
			if expr.Local then
				out = out .. expr.Local.Name
			else
				out = out .. expr.Name
			end
		elseif expr.AstType == 'NumberExpr' then
			out = out .. expr.Value.Data
		elseif expr.AstType == 'StringExpr' then
			out = out .. expr.Value.Data
		elseif expr.AstType == 'BooleanExpr' then
			out = out .. tostring(expr.Value)
		elseif expr.AstType == 'NilExpr' then
			out = joinStatementsSafe(out, "nil")
		elseif expr.AstType == 'BinopExpr' then
			out = joinStatementsSafe(out, formatExpr(expr.Lhs))
			out = joinStatementsSafe(out, expr.Op)
			out = joinStatementsSafe(out, formatExpr(expr.Rhs))
		elseif expr.AstType == 'UnopExpr' then
			out = joinStatementsSafe(out, expr.Op)
			out = joinStatementsSafe(out, formatExpr(expr.Rhs))
		elseif expr.AstType == 'DotsExpr' then
			out = out .. "..."
		elseif expr.AstType == 'CallExpr' then
			out = out .. formatExpr(expr.Base)
			out = out .. "("

			for i = 1, #expr.Arguments do
				out = out .. formatExpr(expr.Arguments[i])

				if i ~= #expr.Arguments then
					out = out .. ","
				end
			end

			out = out .. ")"
		elseif expr.AstType == 'TableCallExpr' then
			out = out .. formatExpr(expr.Base)
			out = out .. formatExpr(expr.Arguments[1])
		elseif expr.AstType == 'StringCallExpr' then
			out = out .. formatExpr(expr.Base)
			out = out .. expr.Arguments[1].Data
		elseif expr.AstType == 'IndexExpr' then
			out = out .. formatExpr(expr.Base) .. "[" .. formatExpr(expr.Index) .. "]"
		elseif expr.AstType == 'MemberExpr' then
			out = out .. formatExpr(expr.Base) .. expr.Indexer .. expr.Ident.Data
		elseif expr.AstType == 'Function' then
			expr.Scope:ObfuscateVariables()
			out = out .. "function("

			if #expr.Arguments > 0 then
				for i = 1, #expr.Arguments do
					out = out .. expr.Arguments[i].Name

					if i ~= #expr.Arguments then
						out = out .. ","
					elseif expr.VarArg then
						out = out .. ",..."
					end
				end
			elseif expr.VarArg then
				out = out .. "..."
			end

			out = out .. ")"
			out = joinStatementsSafe(out, formatStatlist(expr.Body))
			out = joinStatementsSafe(out, "end")
		elseif expr.AstType == 'ConstructorExpr' then
			out = out .. "{"

			for i = 1, #expr.EntryList do
				local entry = expr.EntryList[i]

				if entry.Type == 'Key' then
					out = out .. "[" .. formatExpr(entry.Key) .. "]=" .. formatExpr(entry.Value)
				elseif entry.Type == 'Value' then
					out = out .. formatExpr(entry.Value)
				elseif entry.Type == 'KeyString' then
					out = out .. entry.Key .. "=" .. formatExpr(entry.Value)
				end

				if i ~= #expr.EntryList then
					out = out .. ","
				end
			end

			out = out .. "}"
		end

		out = out .. string.rep(')', expr.ParenCount or 0)
		count = count + #out

		return out
	end

	local formatStatement = function(statement)
		local out = ''

		if statement.AstType == 'AssignmentStatement' then
			for i = 1, #statement.Lhs do
				out = out .. formatExpr(statement.Lhs[i])

				if i ~= #statement.Lhs then
					out = out .. ","
				end
			end

			if #statement.Rhs > 0 then
				out = out .. "="

				for i = 1, #statement.Rhs do
					out = out .. formatExpr(statement.Rhs[i])

					if i ~= #statement.Rhs then
						out = out .. ","
					end
				end
			end
		elseif statement.AstType == 'CallStatement' then
			out = formatExpr(statement.Expression)
		elseif statement.AstType == 'LocalStatement' then
			out = out .. "local "

			for i = 1, #statement.LocalList do
				out = out .. statement.LocalList[i].Name

				if i ~= #statement.LocalList then
					out = out .. ","
				end
			end

			if #statement.InitList > 0 then
				out = out .. "="

				for i = 1, #statement.InitList do
					out = out .. formatExpr(statement.InitList[i])

					if i ~= #statement.InitList then
						out = out .. ","
					end
				end
			end
		elseif statement.AstType == 'IfStatement' then
			out = joinStatementsSafe("if", formatExpr(statement.Clauses[1].Condition))
			out = joinStatementsSafe(out, "then")
			out = joinStatementsSafe(out, formatStatlist(statement.Clauses[1].Body))

			for i = 2, #statement.Clauses do
				local st = statement.Clauses[i]

				if st.Condition then
					out = joinStatementsSafe(out, "elseif")
					out = joinStatementsSafe(out, formatExpr(st.Condition))
					out = joinStatementsSafe(out, "then")
				else
					out = joinStatementsSafe(out, "else")
				end

				out = joinStatementsSafe(out, formatStatlist(st.Body))
			end

			out = joinStatementsSafe(out, "end")
		elseif statement.AstType == 'WhileStatement' then
			out = joinStatementsSafe("while", formatExpr(statement.Condition))
			out = joinStatementsSafe(out, "do")
			out = joinStatementsSafe(out, formatStatlist(statement.Body))
			out = joinStatementsSafe(out, "end")
		elseif statement.AstType == 'DoStatement' then
			out = joinStatementsSafe(out, "do")
			out = joinStatementsSafe(out, formatStatlist(statement.Body))
			out = joinStatementsSafe(out, "end")
		elseif statement.AstType == 'ReturnStatement' then
			out = "return"

			for i = 1, #statement.Arguments do
				out = joinStatementsSafe(out, formatExpr(statement.Arguments[i]))

				if i ~= #statement.Arguments then
					out = out .. ","
				end
			end
		elseif statement.AstType == 'BreakStatement' then
			out = "break"
		elseif statement.AstType == 'RepeatStatement' then
			out = "repeat"
			out = joinStatementsSafe(out, formatStatlist(statement.Body))
			out = joinStatementsSafe(out, "until")
			out = joinStatementsSafe(out, formatExpr(statement.Condition))
		elseif statement.AstType == 'Function' then
			statement.Scope:ObfuscateVariables()

			if statement.IsLocal then
				out = "local"
			end

			out = joinStatementsSafe(out, "function ")

			if statement.IsLocal then
				out = out .. statement.Name.Name
			else
				out = out .. formatExpr(statement.Name)
			end

			out = out .. "("

			if #statement.Arguments > 0 then
				for i = 1, #statement.Arguments do
					out = out .. statement.Arguments[i].Name

					if i ~= #statement.Arguments then
						out = out .. ","
					elseif statement.VarArg then
						print("Apply vararg")
						out = out .. ",..."
					end
				end
			elseif statement.VarArg then
				out = out .. "..."
			end

			out = out .. ")"
			out = joinStatementsSafe(out, formatStatlist(statement.Body))
			out = joinStatementsSafe(out, "end")
		elseif statement.AstType == 'GenericForStatement' then
			statement.Scope:ObfuscateVariables()
			out = "for "

			for i = 1, #statement.VariableList do
				out = out .. statement.VariableList[i].Name

				if i ~= #statement.VariableList then
					out = out .. ","
				end
			end

			out = out .. " in"

			for i = 1, #statement.Generators do
				out = joinStatementsSafe(out, formatExpr(statement.Generators[i]))

				if i ~= #statement.Generators then
					out = joinStatementsSafe(out, ',')
				end
			end

			out = joinStatementsSafe(out, "do")
			out = joinStatementsSafe(out, formatStatlist(statement.Body))
			out = joinStatementsSafe(out, "end")
		elseif statement.AstType == 'NumericForStatement' then
			out = "for "
			out = out .. statement.Variable.Name .. "="
			out = out .. formatExpr(statement.Start) .. "," .. formatExpr(statement.End)

			if statement.Step then
				out = out .. "," .. formatExpr(statement.Step)
			end

			out = joinStatementsSafe(out, "do")
			out = joinStatementsSafe(out, formatStatlist(statement.Body))
			out = joinStatementsSafe(out, "end")
		elseif statement.AstType == 'LabelStatement' then
			out = getIndentation() .. "::" .. statement.Label .. "::"
		elseif statement.AstType == 'GotoStatement' then
			out = getIndentation() .. "goto " .. statement.Label
		elseif statement.AstType == 'Comment' then
		else
			print("Unknown AST Type: " .. statement.AstType)
		end

		count = count + #out

		return out
	end

	formatStatlist = function(statList)
		local out = ''
		statList.Scope:ObfuscateVariables()

		for _, stat in pairs(statList.Body) do
			out = joinStatementsSafe(out, formatStatement(stat), ';')
		end

		return out
	end

	ast.Scope:ObfuscateVariables()

	return formatStatlist(ast)
end

function mLogs.minify(src)
	src = string.Replace(src, "!=", "~=")
	local success, ast = ParseLua(src)
	if (not success) then return false end

	return true, Format_Mini(ast)
end