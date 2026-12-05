import Round2uBatch2226Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2226G144 : Budget r2226Packed 2226 r2226Den 2304 16 5 := by decide +kernel
private theorem r2226G145 : Budget r2226Packed 2226 r2226Den 2320 16 6 := by decide +kernel
private theorem r2226G146 : Budget r2226Packed 2226 r2226Den 2336 16 2 := by decide +kernel
private theorem r2226G147 : Budget r2226Packed 2226 r2226Den 2352 16 2 := by decide +kernel
private theorem r2226G148 : Budget r2226Packed 2226 r2226Den 2368 16 2 := by decide +kernel
private theorem r2226G149 : Budget r2226Packed 2226 r2226Den 2384 16 1 := by decide +kernel
private theorem r2226G150 : Budget r2226Packed 2226 r2226Den 2400 16 1 := by decide +kernel
private theorem r2226G151 : Budget r2226Packed 2226 r2226Den 2416 16 1 := by decide +kernel
private theorem r2226G152 : Budget r2226Packed 2226 r2226Den 2432 16 1 := by decide +kernel
private theorem r2226G153 : Budget r2226Packed 2226 r2226Den 2448 16 1 := by decide +kernel
private theorem r2226G154 : Budget r2226Packed 2226 r2226Den 2464 16 1 := by decide +kernel
private theorem r2226G155 : Budget r2226Packed 2226 r2226Den 2480 16 1 := by decide +kernel
private theorem r2226G156 : Budget r2226Packed 2226 r2226Den 2496 16 1 := by decide +kernel
private theorem r2226G157 : Budget r2226Packed 2226 r2226Den 2512 16 1 := by decide +kernel
private theorem r2226G158 : Budget r2226Packed 2226 r2226Den 2528 16 1 := by decide +kernel
private theorem r2226G159 : Budget r2226Packed 2226 r2226Den 2544 16 1 := by decide +kernel
private theorem r2226G160 : Budget r2226Packed 2226 r2226Den 2560 16 1 := by decide +kernel
private theorem r2226G161 : Budget r2226Packed 2226 r2226Den 2576 16 2 := by decide +kernel
private theorem r2226G162 : Budget r2226Packed 2226 r2226Den 2592 16 2 := by decide +kernel
private theorem r2226G163 : Budget r2226Packed 2226 r2226Den 2608 16 2 := by decide +kernel
private theorem r2226G164 : Budget r2226Packed 2226 r2226Den 2624 16 3 := by decide +kernel
private theorem r2226G165 : Budget r2226Packed 2226 r2226Den 2640 16 4 := by decide +kernel
private theorem r2226G166 : Budget r2226Packed 2226 r2226Den 2656 16 3 := by decide +kernel
private theorem r2226G167 : Budget r2226Packed 2226 r2226Den 2672 16 3 := by decide +kernel
private theorem r2226G168 : Budget r2226Packed 2226 r2226Den 2688 16 1 := by decide +kernel
private theorem r2226G169 : Budget r2226Packed 2226 r2226Den 2704 4 0 := by decide +kernel
private theorem r2226S2304N32 : Budget r2226Packed 2226 r2226Den 2304 32 11 := @join r2226Packed 2226 r2226Den 2304 16 16 5 6 r2226G144 r2226G145
private theorem r2226S2336N32 : Budget r2226Packed 2226 r2226Den 2336 32 4 := @join r2226Packed 2226 r2226Den 2336 16 16 2 2 r2226G146 r2226G147
private theorem r2226S2368N32 : Budget r2226Packed 2226 r2226Den 2368 32 3 := @join r2226Packed 2226 r2226Den 2368 16 16 2 1 r2226G148 r2226G149
private theorem r2226S2400N32 : Budget r2226Packed 2226 r2226Den 2400 32 2 := @join r2226Packed 2226 r2226Den 2400 16 16 1 1 r2226G150 r2226G151
private theorem r2226S2432N32 : Budget r2226Packed 2226 r2226Den 2432 32 2 := @join r2226Packed 2226 r2226Den 2432 16 16 1 1 r2226G152 r2226G153
private theorem r2226S2464N32 : Budget r2226Packed 2226 r2226Den 2464 32 2 := @join r2226Packed 2226 r2226Den 2464 16 16 1 1 r2226G154 r2226G155
private theorem r2226S2496N32 : Budget r2226Packed 2226 r2226Den 2496 32 2 := @join r2226Packed 2226 r2226Den 2496 16 16 1 1 r2226G156 r2226G157
private theorem r2226S2528N32 : Budget r2226Packed 2226 r2226Den 2528 32 2 := @join r2226Packed 2226 r2226Den 2528 16 16 1 1 r2226G158 r2226G159
private theorem r2226S2560N32 : Budget r2226Packed 2226 r2226Den 2560 32 3 := @join r2226Packed 2226 r2226Den 2560 16 16 1 2 r2226G160 r2226G161
private theorem r2226S2592N32 : Budget r2226Packed 2226 r2226Den 2592 32 4 := @join r2226Packed 2226 r2226Den 2592 16 16 2 2 r2226G162 r2226G163
private theorem r2226S2624N32 : Budget r2226Packed 2226 r2226Den 2624 32 7 := @join r2226Packed 2226 r2226Den 2624 16 16 3 4 r2226G164 r2226G165
private theorem r2226S2656N32 : Budget r2226Packed 2226 r2226Den 2656 32 6 := @join r2226Packed 2226 r2226Den 2656 16 16 3 3 r2226G166 r2226G167
private theorem r2226S2688N20 : Budget r2226Packed 2226 r2226Den 2688 20 1 := @join r2226Packed 2226 r2226Den 2688 16 4 1 0 r2226G168 r2226G169
private theorem r2226S2304N64 : Budget r2226Packed 2226 r2226Den 2304 64 15 := @join r2226Packed 2226 r2226Den 2304 32 32 11 4 r2226S2304N32 r2226S2336N32
private theorem r2226S2368N64 : Budget r2226Packed 2226 r2226Den 2368 64 5 := @join r2226Packed 2226 r2226Den 2368 32 32 3 2 r2226S2368N32 r2226S2400N32
private theorem r2226S2432N64 : Budget r2226Packed 2226 r2226Den 2432 64 4 := @join r2226Packed 2226 r2226Den 2432 32 32 2 2 r2226S2432N32 r2226S2464N32
private theorem r2226S2496N64 : Budget r2226Packed 2226 r2226Den 2496 64 4 := @join r2226Packed 2226 r2226Den 2496 32 32 2 2 r2226S2496N32 r2226S2528N32
private theorem r2226S2560N64 : Budget r2226Packed 2226 r2226Den 2560 64 7 := @join r2226Packed 2226 r2226Den 2560 32 32 3 4 r2226S2560N32 r2226S2592N32
private theorem r2226S2624N64 : Budget r2226Packed 2226 r2226Den 2624 64 13 := @join r2226Packed 2226 r2226Den 2624 32 32 7 6 r2226S2624N32 r2226S2656N32
private theorem r2226S2304N128 : Budget r2226Packed 2226 r2226Den 2304 128 20 := @join r2226Packed 2226 r2226Den 2304 64 64 15 5 r2226S2304N64 r2226S2368N64
private theorem r2226S2432N128 : Budget r2226Packed 2226 r2226Den 2432 128 8 := @join r2226Packed 2226 r2226Den 2432 64 64 4 4 r2226S2432N64 r2226S2496N64
private theorem r2226S2560N128 : Budget r2226Packed 2226 r2226Den 2560 128 20 := @join r2226Packed 2226 r2226Den 2560 64 64 7 13 r2226S2560N64 r2226S2624N64
private theorem r2226S2304N256 : Budget r2226Packed 2226 r2226Den 2304 256 28 := @join r2226Packed 2226 r2226Den 2304 128 128 20 8 r2226S2304N128 r2226S2432N128
private theorem r2226S2560N148 : Budget r2226Packed 2226 r2226Den 2560 148 21 := @join r2226Packed 2226 r2226Den 2560 128 20 20 1 r2226S2560N128 r2226S2688N20
private theorem r2226S2304N404 : Budget r2226Packed 2226 r2226Den 2304 404 49 := @join r2226Packed 2226 r2226Den 2304 256 148 28 21 r2226S2304N256 r2226S2560N148
theorem r2226Part3 : Budget r2226Packed 2226 r2226Den 2304 404 49 := r2226S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
