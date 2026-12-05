import Round2uBatch2418Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2418G144 : Budget r2418Packed 2418 r2418Den 2304 16 1 := by decide +kernel
private theorem r2418G145 : Budget r2418Packed 2418 r2418Den 2320 16 1 := by decide +kernel
private theorem r2418G146 : Budget r2418Packed 2418 r2418Den 2336 16 1 := by decide +kernel
private theorem r2418G147 : Budget r2418Packed 2418 r2418Den 2352 16 1 := by decide +kernel
private theorem r2418G148 : Budget r2418Packed 2418 r2418Den 2368 16 4 := by decide +kernel
private theorem r2418G149 : Budget r2418Packed 2418 r2418Den 2384 16 74 := by decide +kernel
private theorem r2418G150 : Budget r2418Packed 2418 r2418Den 2400 16 91 := by decide +kernel
private theorem r2418G151 : Budget r2418Packed 2418 r2418Den 2416 16 78 := by decide +kernel
private theorem r2418G152 : Budget r2418Packed 2418 r2418Den 2432 16 59 := by decide +kernel
private theorem r2418G153 : Budget r2418Packed 2418 r2418Den 2448 16 38 := by decide +kernel
private theorem r2418G154 : Budget r2418Packed 2418 r2418Den 2464 16 26 := by decide +kernel
private theorem r2418G155 : Budget r2418Packed 2418 r2418Den 2480 16 39 := by decide +kernel
private theorem r2418G156 : Budget r2418Packed 2418 r2418Den 2496 16 53 := by decide +kernel
private theorem r2418G157 : Budget r2418Packed 2418 r2418Den 2512 16 27 := by decide +kernel
private theorem r2418G158 : Budget r2418Packed 2418 r2418Den 2528 16 29 := by decide +kernel
private theorem r2418G159 : Budget r2418Packed 2418 r2418Den 2544 16 65 := by decide +kernel
private theorem r2418G160 : Budget r2418Packed 2418 r2418Den 2560 16 125 := by decide +kernel
private theorem r2418G161 : Budget r2418Packed 2418 r2418Den 2576 16 250 := by decide +kernel
private theorem r2418G162 : Budget r2418Packed 2418 r2418Den 2592 16 258 := by decide +kernel
private theorem r2418G163 : Budget r2418Packed 2418 r2418Den 2608 16 191 := by decide +kernel
private theorem r2418G164 : Budget r2418Packed 2418 r2418Den 2624 16 156 := by decide +kernel
private theorem r2418G165 : Budget r2418Packed 2418 r2418Den 2640 16 249 := by decide +kernel
private theorem r2418G166 : Budget r2418Packed 2418 r2418Den 2656 16 288 := by decide +kernel
private theorem r2418G167 : Budget r2418Packed 2418 r2418Den 2672 16 294 := by decide +kernel
private theorem r2418G168 : Budget r2418Packed 2418 r2418Den 2688 16 12 := by decide +kernel
private theorem r2418G169 : Budget r2418Packed 2418 r2418Den 2704 4 0 := by decide +kernel
private theorem r2418S2304N32 : Budget r2418Packed 2418 r2418Den 2304 32 2 := @join r2418Packed 2418 r2418Den 2304 16 16 1 1 r2418G144 r2418G145
private theorem r2418S2336N32 : Budget r2418Packed 2418 r2418Den 2336 32 2 := @join r2418Packed 2418 r2418Den 2336 16 16 1 1 r2418G146 r2418G147
private theorem r2418S2368N32 : Budget r2418Packed 2418 r2418Den 2368 32 78 := @join r2418Packed 2418 r2418Den 2368 16 16 4 74 r2418G148 r2418G149
private theorem r2418S2400N32 : Budget r2418Packed 2418 r2418Den 2400 32 169 := @join r2418Packed 2418 r2418Den 2400 16 16 91 78 r2418G150 r2418G151
private theorem r2418S2432N32 : Budget r2418Packed 2418 r2418Den 2432 32 97 := @join r2418Packed 2418 r2418Den 2432 16 16 59 38 r2418G152 r2418G153
private theorem r2418S2464N32 : Budget r2418Packed 2418 r2418Den 2464 32 65 := @join r2418Packed 2418 r2418Den 2464 16 16 26 39 r2418G154 r2418G155
private theorem r2418S2496N32 : Budget r2418Packed 2418 r2418Den 2496 32 80 := @join r2418Packed 2418 r2418Den 2496 16 16 53 27 r2418G156 r2418G157
private theorem r2418S2528N32 : Budget r2418Packed 2418 r2418Den 2528 32 94 := @join r2418Packed 2418 r2418Den 2528 16 16 29 65 r2418G158 r2418G159
private theorem r2418S2560N32 : Budget r2418Packed 2418 r2418Den 2560 32 375 := @join r2418Packed 2418 r2418Den 2560 16 16 125 250 r2418G160 r2418G161
private theorem r2418S2592N32 : Budget r2418Packed 2418 r2418Den 2592 32 449 := @join r2418Packed 2418 r2418Den 2592 16 16 258 191 r2418G162 r2418G163
private theorem r2418S2624N32 : Budget r2418Packed 2418 r2418Den 2624 32 405 := @join r2418Packed 2418 r2418Den 2624 16 16 156 249 r2418G164 r2418G165
private theorem r2418S2656N32 : Budget r2418Packed 2418 r2418Den 2656 32 582 := @join r2418Packed 2418 r2418Den 2656 16 16 288 294 r2418G166 r2418G167
private theorem r2418S2688N20 : Budget r2418Packed 2418 r2418Den 2688 20 12 := @join r2418Packed 2418 r2418Den 2688 16 4 12 0 r2418G168 r2418G169
private theorem r2418S2304N64 : Budget r2418Packed 2418 r2418Den 2304 64 4 := @join r2418Packed 2418 r2418Den 2304 32 32 2 2 r2418S2304N32 r2418S2336N32
private theorem r2418S2368N64 : Budget r2418Packed 2418 r2418Den 2368 64 247 := @join r2418Packed 2418 r2418Den 2368 32 32 78 169 r2418S2368N32 r2418S2400N32
private theorem r2418S2432N64 : Budget r2418Packed 2418 r2418Den 2432 64 162 := @join r2418Packed 2418 r2418Den 2432 32 32 97 65 r2418S2432N32 r2418S2464N32
private theorem r2418S2496N64 : Budget r2418Packed 2418 r2418Den 2496 64 174 := @join r2418Packed 2418 r2418Den 2496 32 32 80 94 r2418S2496N32 r2418S2528N32
private theorem r2418S2560N64 : Budget r2418Packed 2418 r2418Den 2560 64 824 := @join r2418Packed 2418 r2418Den 2560 32 32 375 449 r2418S2560N32 r2418S2592N32
private theorem r2418S2624N64 : Budget r2418Packed 2418 r2418Den 2624 64 987 := @join r2418Packed 2418 r2418Den 2624 32 32 405 582 r2418S2624N32 r2418S2656N32
private theorem r2418S2304N128 : Budget r2418Packed 2418 r2418Den 2304 128 251 := @join r2418Packed 2418 r2418Den 2304 64 64 4 247 r2418S2304N64 r2418S2368N64
private theorem r2418S2432N128 : Budget r2418Packed 2418 r2418Den 2432 128 336 := @join r2418Packed 2418 r2418Den 2432 64 64 162 174 r2418S2432N64 r2418S2496N64
private theorem r2418S2560N128 : Budget r2418Packed 2418 r2418Den 2560 128 1811 := @join r2418Packed 2418 r2418Den 2560 64 64 824 987 r2418S2560N64 r2418S2624N64
private theorem r2418S2304N256 : Budget r2418Packed 2418 r2418Den 2304 256 587 := @join r2418Packed 2418 r2418Den 2304 128 128 251 336 r2418S2304N128 r2418S2432N128
private theorem r2418S2560N148 : Budget r2418Packed 2418 r2418Den 2560 148 1823 := @join r2418Packed 2418 r2418Den 2560 128 20 1811 12 r2418S2560N128 r2418S2688N20
private theorem r2418S2304N404 : Budget r2418Packed 2418 r2418Den 2304 404 2410 := @join r2418Packed 2418 r2418Den 2304 256 148 587 1823 r2418S2304N256 r2418S2560N148
theorem r2418Part3 : Budget r2418Packed 2418 r2418Den 2304 404 2410 := r2418S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
