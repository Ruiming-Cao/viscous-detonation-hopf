import Round2uBatch2576Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2576G144 : Budget r2576Packed 2576 r2576Den 2304 16 1 := by decide +kernel
private theorem r2576G145 : Budget r2576Packed 2576 r2576Den 2320 16 1 := by decide +kernel
private theorem r2576G146 : Budget r2576Packed 2576 r2576Den 2336 16 1 := by decide +kernel
private theorem r2576G147 : Budget r2576Packed 2576 r2576Den 2352 16 1 := by decide +kernel
private theorem r2576G148 : Budget r2576Packed 2576 r2576Den 2368 16 1 := by decide +kernel
private theorem r2576G149 : Budget r2576Packed 2576 r2576Den 2384 16 17 := by decide +kernel
private theorem r2576G150 : Budget r2576Packed 2576 r2576Den 2400 16 30 := by decide +kernel
private theorem r2576G151 : Budget r2576Packed 2576 r2576Den 2416 16 10 := by decide +kernel
private theorem r2576G152 : Budget r2576Packed 2576 r2576Den 2432 16 10 := by decide +kernel
private theorem r2576G153 : Budget r2576Packed 2576 r2576Den 2448 16 6 := by decide +kernel
private theorem r2576G154 : Budget r2576Packed 2576 r2576Den 2464 16 7 := by decide +kernel
private theorem r2576G155 : Budget r2576Packed 2576 r2576Den 2480 16 13 := by decide +kernel
private theorem r2576G156 : Budget r2576Packed 2576 r2576Den 2496 16 14 := by decide +kernel
private theorem r2576G157 : Budget r2576Packed 2576 r2576Den 2512 16 18 := by decide +kernel
private theorem r2576G158 : Budget r2576Packed 2576 r2576Den 2528 16 21 := by decide +kernel
private theorem r2576G159 : Budget r2576Packed 2576 r2576Den 2544 16 33 := by decide +kernel
private theorem r2576G160 : Budget r2576Packed 2576 r2576Den 2560 16 30 := by decide +kernel
private theorem r2576G161 : Budget r2576Packed 2576 r2576Den 2576 16 26 := by decide +kernel
private theorem r2576G162 : Budget r2576Packed 2576 r2576Den 2592 16 40 := by decide +kernel
private theorem r2576G163 : Budget r2576Packed 2576 r2576Den 2608 16 56 := by decide +kernel
private theorem r2576G164 : Budget r2576Packed 2576 r2576Den 2624 16 47 := by decide +kernel
private theorem r2576G165 : Budget r2576Packed 2576 r2576Den 2640 16 80 := by decide +kernel
private theorem r2576G166 : Budget r2576Packed 2576 r2576Den 2656 16 90 := by decide +kernel
private theorem r2576G167 : Budget r2576Packed 2576 r2576Den 2672 16 101 := by decide +kernel
private theorem r2576G168 : Budget r2576Packed 2576 r2576Den 2688 16 3 := by decide +kernel
private theorem r2576G169 : Budget r2576Packed 2576 r2576Den 2704 4 0 := by decide +kernel
private theorem r2576S2304N32 : Budget r2576Packed 2576 r2576Den 2304 32 2 := @join r2576Packed 2576 r2576Den 2304 16 16 1 1 r2576G144 r2576G145
private theorem r2576S2336N32 : Budget r2576Packed 2576 r2576Den 2336 32 2 := @join r2576Packed 2576 r2576Den 2336 16 16 1 1 r2576G146 r2576G147
private theorem r2576S2368N32 : Budget r2576Packed 2576 r2576Den 2368 32 18 := @join r2576Packed 2576 r2576Den 2368 16 16 1 17 r2576G148 r2576G149
private theorem r2576S2400N32 : Budget r2576Packed 2576 r2576Den 2400 32 40 := @join r2576Packed 2576 r2576Den 2400 16 16 30 10 r2576G150 r2576G151
private theorem r2576S2432N32 : Budget r2576Packed 2576 r2576Den 2432 32 16 := @join r2576Packed 2576 r2576Den 2432 16 16 10 6 r2576G152 r2576G153
private theorem r2576S2464N32 : Budget r2576Packed 2576 r2576Den 2464 32 20 := @join r2576Packed 2576 r2576Den 2464 16 16 7 13 r2576G154 r2576G155
private theorem r2576S2496N32 : Budget r2576Packed 2576 r2576Den 2496 32 32 := @join r2576Packed 2576 r2576Den 2496 16 16 14 18 r2576G156 r2576G157
private theorem r2576S2528N32 : Budget r2576Packed 2576 r2576Den 2528 32 54 := @join r2576Packed 2576 r2576Den 2528 16 16 21 33 r2576G158 r2576G159
private theorem r2576S2560N32 : Budget r2576Packed 2576 r2576Den 2560 32 56 := @join r2576Packed 2576 r2576Den 2560 16 16 30 26 r2576G160 r2576G161
private theorem r2576S2592N32 : Budget r2576Packed 2576 r2576Den 2592 32 96 := @join r2576Packed 2576 r2576Den 2592 16 16 40 56 r2576G162 r2576G163
private theorem r2576S2624N32 : Budget r2576Packed 2576 r2576Den 2624 32 127 := @join r2576Packed 2576 r2576Den 2624 16 16 47 80 r2576G164 r2576G165
private theorem r2576S2656N32 : Budget r2576Packed 2576 r2576Den 2656 32 191 := @join r2576Packed 2576 r2576Den 2656 16 16 90 101 r2576G166 r2576G167
private theorem r2576S2688N20 : Budget r2576Packed 2576 r2576Den 2688 20 3 := @join r2576Packed 2576 r2576Den 2688 16 4 3 0 r2576G168 r2576G169
private theorem r2576S2304N64 : Budget r2576Packed 2576 r2576Den 2304 64 4 := @join r2576Packed 2576 r2576Den 2304 32 32 2 2 r2576S2304N32 r2576S2336N32
private theorem r2576S2368N64 : Budget r2576Packed 2576 r2576Den 2368 64 58 := @join r2576Packed 2576 r2576Den 2368 32 32 18 40 r2576S2368N32 r2576S2400N32
private theorem r2576S2432N64 : Budget r2576Packed 2576 r2576Den 2432 64 36 := @join r2576Packed 2576 r2576Den 2432 32 32 16 20 r2576S2432N32 r2576S2464N32
private theorem r2576S2496N64 : Budget r2576Packed 2576 r2576Den 2496 64 86 := @join r2576Packed 2576 r2576Den 2496 32 32 32 54 r2576S2496N32 r2576S2528N32
private theorem r2576S2560N64 : Budget r2576Packed 2576 r2576Den 2560 64 152 := @join r2576Packed 2576 r2576Den 2560 32 32 56 96 r2576S2560N32 r2576S2592N32
private theorem r2576S2624N64 : Budget r2576Packed 2576 r2576Den 2624 64 318 := @join r2576Packed 2576 r2576Den 2624 32 32 127 191 r2576S2624N32 r2576S2656N32
private theorem r2576S2304N128 : Budget r2576Packed 2576 r2576Den 2304 128 62 := @join r2576Packed 2576 r2576Den 2304 64 64 4 58 r2576S2304N64 r2576S2368N64
private theorem r2576S2432N128 : Budget r2576Packed 2576 r2576Den 2432 128 122 := @join r2576Packed 2576 r2576Den 2432 64 64 36 86 r2576S2432N64 r2576S2496N64
private theorem r2576S2560N128 : Budget r2576Packed 2576 r2576Den 2560 128 470 := @join r2576Packed 2576 r2576Den 2560 64 64 152 318 r2576S2560N64 r2576S2624N64
private theorem r2576S2304N256 : Budget r2576Packed 2576 r2576Den 2304 256 184 := @join r2576Packed 2576 r2576Den 2304 128 128 62 122 r2576S2304N128 r2576S2432N128
private theorem r2576S2560N148 : Budget r2576Packed 2576 r2576Den 2560 148 473 := @join r2576Packed 2576 r2576Den 2560 128 20 470 3 r2576S2560N128 r2576S2688N20
private theorem r2576S2304N404 : Budget r2576Packed 2576 r2576Den 2304 404 657 := @join r2576Packed 2576 r2576Den 2304 256 148 184 473 r2576S2304N256 r2576S2560N148
theorem r2576Part3 : Budget r2576Packed 2576 r2576Den 2304 404 657 := r2576S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
