import Round2uBatch2586Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2586G144 : Budget r2586Packed 2586 r2586Den 2304 16 1 := by decide +kernel
private theorem r2586G145 : Budget r2586Packed 2586 r2586Den 2320 16 1 := by decide +kernel
private theorem r2586G146 : Budget r2586Packed 2586 r2586Den 2336 16 1 := by decide +kernel
private theorem r2586G147 : Budget r2586Packed 2586 r2586Den 2352 16 1 := by decide +kernel
private theorem r2586G148 : Budget r2586Packed 2586 r2586Den 2368 16 5 := by decide +kernel
private theorem r2586G149 : Budget r2586Packed 2586 r2586Den 2384 16 83 := by decide +kernel
private theorem r2586G150 : Budget r2586Packed 2586 r2586Den 2400 16 117 := by decide +kernel
private theorem r2586G151 : Budget r2586Packed 2586 r2586Den 2416 16 102 := by decide +kernel
private theorem r2586G152 : Budget r2586Packed 2586 r2586Den 2432 16 96 := by decide +kernel
private theorem r2586G153 : Budget r2586Packed 2586 r2586Den 2448 16 84 := by decide +kernel
private theorem r2586G154 : Budget r2586Packed 2586 r2586Den 2464 16 82 := by decide +kernel
private theorem r2586G155 : Budget r2586Packed 2586 r2586Den 2480 16 68 := by decide +kernel
private theorem r2586G156 : Budget r2586Packed 2586 r2586Den 2496 16 65 := by decide +kernel
private theorem r2586G157 : Budget r2586Packed 2586 r2586Den 2512 16 67 := by decide +kernel
private theorem r2586G158 : Budget r2586Packed 2586 r2586Den 2528 16 110 := by decide +kernel
private theorem r2586G159 : Budget r2586Packed 2586 r2586Den 2544 16 104 := by decide +kernel
private theorem r2586G160 : Budget r2586Packed 2586 r2586Den 2560 16 221 := by decide +kernel
private theorem r2586G161 : Budget r2586Packed 2586 r2586Den 2576 16 160 := by decide +kernel
private theorem r2586G162 : Budget r2586Packed 2586 r2586Den 2592 16 251 := by decide +kernel
private theorem r2586G163 : Budget r2586Packed 2586 r2586Den 2608 16 300 := by decide +kernel
private theorem r2586G164 : Budget r2586Packed 2586 r2586Den 2624 16 150 := by decide +kernel
private theorem r2586G165 : Budget r2586Packed 2586 r2586Den 2640 16 502 := by decide +kernel
private theorem r2586G166 : Budget r2586Packed 2586 r2586Den 2656 16 877 := by decide +kernel
private theorem r2586G167 : Budget r2586Packed 2586 r2586Den 2672 16 740 := by decide +kernel
private theorem r2586G168 : Budget r2586Packed 2586 r2586Den 2688 16 12 := by decide +kernel
private theorem r2586G169 : Budget r2586Packed 2586 r2586Den 2704 4 0 := by decide +kernel
private theorem r2586S2304N32 : Budget r2586Packed 2586 r2586Den 2304 32 2 := @join r2586Packed 2586 r2586Den 2304 16 16 1 1 r2586G144 r2586G145
private theorem r2586S2336N32 : Budget r2586Packed 2586 r2586Den 2336 32 2 := @join r2586Packed 2586 r2586Den 2336 16 16 1 1 r2586G146 r2586G147
private theorem r2586S2368N32 : Budget r2586Packed 2586 r2586Den 2368 32 88 := @join r2586Packed 2586 r2586Den 2368 16 16 5 83 r2586G148 r2586G149
private theorem r2586S2400N32 : Budget r2586Packed 2586 r2586Den 2400 32 219 := @join r2586Packed 2586 r2586Den 2400 16 16 117 102 r2586G150 r2586G151
private theorem r2586S2432N32 : Budget r2586Packed 2586 r2586Den 2432 32 180 := @join r2586Packed 2586 r2586Den 2432 16 16 96 84 r2586G152 r2586G153
private theorem r2586S2464N32 : Budget r2586Packed 2586 r2586Den 2464 32 150 := @join r2586Packed 2586 r2586Den 2464 16 16 82 68 r2586G154 r2586G155
private theorem r2586S2496N32 : Budget r2586Packed 2586 r2586Den 2496 32 132 := @join r2586Packed 2586 r2586Den 2496 16 16 65 67 r2586G156 r2586G157
private theorem r2586S2528N32 : Budget r2586Packed 2586 r2586Den 2528 32 214 := @join r2586Packed 2586 r2586Den 2528 16 16 110 104 r2586G158 r2586G159
private theorem r2586S2560N32 : Budget r2586Packed 2586 r2586Den 2560 32 381 := @join r2586Packed 2586 r2586Den 2560 16 16 221 160 r2586G160 r2586G161
private theorem r2586S2592N32 : Budget r2586Packed 2586 r2586Den 2592 32 551 := @join r2586Packed 2586 r2586Den 2592 16 16 251 300 r2586G162 r2586G163
private theorem r2586S2624N32 : Budget r2586Packed 2586 r2586Den 2624 32 652 := @join r2586Packed 2586 r2586Den 2624 16 16 150 502 r2586G164 r2586G165
private theorem r2586S2656N32 : Budget r2586Packed 2586 r2586Den 2656 32 1617 := @join r2586Packed 2586 r2586Den 2656 16 16 877 740 r2586G166 r2586G167
private theorem r2586S2688N20 : Budget r2586Packed 2586 r2586Den 2688 20 12 := @join r2586Packed 2586 r2586Den 2688 16 4 12 0 r2586G168 r2586G169
private theorem r2586S2304N64 : Budget r2586Packed 2586 r2586Den 2304 64 4 := @join r2586Packed 2586 r2586Den 2304 32 32 2 2 r2586S2304N32 r2586S2336N32
private theorem r2586S2368N64 : Budget r2586Packed 2586 r2586Den 2368 64 307 := @join r2586Packed 2586 r2586Den 2368 32 32 88 219 r2586S2368N32 r2586S2400N32
private theorem r2586S2432N64 : Budget r2586Packed 2586 r2586Den 2432 64 330 := @join r2586Packed 2586 r2586Den 2432 32 32 180 150 r2586S2432N32 r2586S2464N32
private theorem r2586S2496N64 : Budget r2586Packed 2586 r2586Den 2496 64 346 := @join r2586Packed 2586 r2586Den 2496 32 32 132 214 r2586S2496N32 r2586S2528N32
private theorem r2586S2560N64 : Budget r2586Packed 2586 r2586Den 2560 64 932 := @join r2586Packed 2586 r2586Den 2560 32 32 381 551 r2586S2560N32 r2586S2592N32
private theorem r2586S2624N64 : Budget r2586Packed 2586 r2586Den 2624 64 2269 := @join r2586Packed 2586 r2586Den 2624 32 32 652 1617 r2586S2624N32 r2586S2656N32
private theorem r2586S2304N128 : Budget r2586Packed 2586 r2586Den 2304 128 311 := @join r2586Packed 2586 r2586Den 2304 64 64 4 307 r2586S2304N64 r2586S2368N64
private theorem r2586S2432N128 : Budget r2586Packed 2586 r2586Den 2432 128 676 := @join r2586Packed 2586 r2586Den 2432 64 64 330 346 r2586S2432N64 r2586S2496N64
private theorem r2586S2560N128 : Budget r2586Packed 2586 r2586Den 2560 128 3201 := @join r2586Packed 2586 r2586Den 2560 64 64 932 2269 r2586S2560N64 r2586S2624N64
private theorem r2586S2304N256 : Budget r2586Packed 2586 r2586Den 2304 256 987 := @join r2586Packed 2586 r2586Den 2304 128 128 311 676 r2586S2304N128 r2586S2432N128
private theorem r2586S2560N148 : Budget r2586Packed 2586 r2586Den 2560 148 3213 := @join r2586Packed 2586 r2586Den 2560 128 20 3201 12 r2586S2560N128 r2586S2688N20
private theorem r2586S2304N404 : Budget r2586Packed 2586 r2586Den 2304 404 4200 := @join r2586Packed 2586 r2586Den 2304 256 148 987 3213 r2586S2304N256 r2586S2560N148
theorem r2586Part3 : Budget r2586Packed 2586 r2586Den 2304 404 4200 := r2586S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
