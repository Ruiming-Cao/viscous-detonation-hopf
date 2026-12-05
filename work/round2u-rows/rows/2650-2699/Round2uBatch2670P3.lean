import Round2uBatch2670Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2670G144 : Budget r2670Packed 2670 r2670Den 2304 16 1 := by decide +kernel
private theorem r2670G145 : Budget r2670Packed 2670 r2670Den 2320 16 1 := by decide +kernel
private theorem r2670G146 : Budget r2670Packed 2670 r2670Den 2336 16 1 := by decide +kernel
private theorem r2670G147 : Budget r2670Packed 2670 r2670Den 2352 16 1 := by decide +kernel
private theorem r2670G148 : Budget r2670Packed 2670 r2670Den 2368 16 2 := by decide +kernel
private theorem r2670G149 : Budget r2670Packed 2670 r2670Den 2384 16 95 := by decide +kernel
private theorem r2670G150 : Budget r2670Packed 2670 r2670Den 2400 16 59 := by decide +kernel
private theorem r2670G151 : Budget r2670Packed 2670 r2670Den 2416 16 58 := by decide +kernel
private theorem r2670G152 : Budget r2670Packed 2670 r2670Den 2432 16 40 := by decide +kernel
private theorem r2670G153 : Budget r2670Packed 2670 r2670Den 2448 16 20 := by decide +kernel
private theorem r2670G154 : Budget r2670Packed 2670 r2670Den 2464 16 48 := by decide +kernel
private theorem r2670G155 : Budget r2670Packed 2670 r2670Den 2480 16 23 := by decide +kernel
private theorem r2670G156 : Budget r2670Packed 2670 r2670Den 2496 16 27 := by decide +kernel
private theorem r2670G157 : Budget r2670Packed 2670 r2670Den 2512 16 45 := by decide +kernel
private theorem r2670G158 : Budget r2670Packed 2670 r2670Den 2528 16 91 := by decide +kernel
private theorem r2670G159 : Budget r2670Packed 2670 r2670Den 2544 16 62 := by decide +kernel
private theorem r2670G160 : Budget r2670Packed 2670 r2670Den 2560 16 117 := by decide +kernel
private theorem r2670G161 : Budget r2670Packed 2670 r2670Den 2576 16 118 := by decide +kernel
private theorem r2670G162 : Budget r2670Packed 2670 r2670Den 2592 16 147 := by decide +kernel
private theorem r2670G163 : Budget r2670Packed 2670 r2670Den 2608 16 202 := by decide +kernel
private theorem r2670G164 : Budget r2670Packed 2670 r2670Den 2624 16 136 := by decide +kernel
private theorem r2670G165 : Budget r2670Packed 2670 r2670Den 2640 16 479 := by decide +kernel
private theorem r2670G166 : Budget r2670Packed 2670 r2670Den 2656 16 637 := by decide +kernel
private theorem r2670G167 : Budget r2670Packed 2670 r2670Den 2672 16 273 := by decide +kernel
private theorem r2670G168 : Budget r2670Packed 2670 r2670Den 2688 16 7 := by decide +kernel
private theorem r2670G169 : Budget r2670Packed 2670 r2670Den 2704 4 0 := by decide +kernel
private theorem r2670S2304N32 : Budget r2670Packed 2670 r2670Den 2304 32 2 := @join r2670Packed 2670 r2670Den 2304 16 16 1 1 r2670G144 r2670G145
private theorem r2670S2336N32 : Budget r2670Packed 2670 r2670Den 2336 32 2 := @join r2670Packed 2670 r2670Den 2336 16 16 1 1 r2670G146 r2670G147
private theorem r2670S2368N32 : Budget r2670Packed 2670 r2670Den 2368 32 97 := @join r2670Packed 2670 r2670Den 2368 16 16 2 95 r2670G148 r2670G149
private theorem r2670S2400N32 : Budget r2670Packed 2670 r2670Den 2400 32 117 := @join r2670Packed 2670 r2670Den 2400 16 16 59 58 r2670G150 r2670G151
private theorem r2670S2432N32 : Budget r2670Packed 2670 r2670Den 2432 32 60 := @join r2670Packed 2670 r2670Den 2432 16 16 40 20 r2670G152 r2670G153
private theorem r2670S2464N32 : Budget r2670Packed 2670 r2670Den 2464 32 71 := @join r2670Packed 2670 r2670Den 2464 16 16 48 23 r2670G154 r2670G155
private theorem r2670S2496N32 : Budget r2670Packed 2670 r2670Den 2496 32 72 := @join r2670Packed 2670 r2670Den 2496 16 16 27 45 r2670G156 r2670G157
private theorem r2670S2528N32 : Budget r2670Packed 2670 r2670Den 2528 32 153 := @join r2670Packed 2670 r2670Den 2528 16 16 91 62 r2670G158 r2670G159
private theorem r2670S2560N32 : Budget r2670Packed 2670 r2670Den 2560 32 235 := @join r2670Packed 2670 r2670Den 2560 16 16 117 118 r2670G160 r2670G161
private theorem r2670S2592N32 : Budget r2670Packed 2670 r2670Den 2592 32 349 := @join r2670Packed 2670 r2670Den 2592 16 16 147 202 r2670G162 r2670G163
private theorem r2670S2624N32 : Budget r2670Packed 2670 r2670Den 2624 32 615 := @join r2670Packed 2670 r2670Den 2624 16 16 136 479 r2670G164 r2670G165
private theorem r2670S2656N32 : Budget r2670Packed 2670 r2670Den 2656 32 910 := @join r2670Packed 2670 r2670Den 2656 16 16 637 273 r2670G166 r2670G167
private theorem r2670S2688N20 : Budget r2670Packed 2670 r2670Den 2688 20 7 := @join r2670Packed 2670 r2670Den 2688 16 4 7 0 r2670G168 r2670G169
private theorem r2670S2304N64 : Budget r2670Packed 2670 r2670Den 2304 64 4 := @join r2670Packed 2670 r2670Den 2304 32 32 2 2 r2670S2304N32 r2670S2336N32
private theorem r2670S2368N64 : Budget r2670Packed 2670 r2670Den 2368 64 214 := @join r2670Packed 2670 r2670Den 2368 32 32 97 117 r2670S2368N32 r2670S2400N32
private theorem r2670S2432N64 : Budget r2670Packed 2670 r2670Den 2432 64 131 := @join r2670Packed 2670 r2670Den 2432 32 32 60 71 r2670S2432N32 r2670S2464N32
private theorem r2670S2496N64 : Budget r2670Packed 2670 r2670Den 2496 64 225 := @join r2670Packed 2670 r2670Den 2496 32 32 72 153 r2670S2496N32 r2670S2528N32
private theorem r2670S2560N64 : Budget r2670Packed 2670 r2670Den 2560 64 584 := @join r2670Packed 2670 r2670Den 2560 32 32 235 349 r2670S2560N32 r2670S2592N32
private theorem r2670S2624N64 : Budget r2670Packed 2670 r2670Den 2624 64 1525 := @join r2670Packed 2670 r2670Den 2624 32 32 615 910 r2670S2624N32 r2670S2656N32
private theorem r2670S2304N128 : Budget r2670Packed 2670 r2670Den 2304 128 218 := @join r2670Packed 2670 r2670Den 2304 64 64 4 214 r2670S2304N64 r2670S2368N64
private theorem r2670S2432N128 : Budget r2670Packed 2670 r2670Den 2432 128 356 := @join r2670Packed 2670 r2670Den 2432 64 64 131 225 r2670S2432N64 r2670S2496N64
private theorem r2670S2560N128 : Budget r2670Packed 2670 r2670Den 2560 128 2109 := @join r2670Packed 2670 r2670Den 2560 64 64 584 1525 r2670S2560N64 r2670S2624N64
private theorem r2670S2304N256 : Budget r2670Packed 2670 r2670Den 2304 256 574 := @join r2670Packed 2670 r2670Den 2304 128 128 218 356 r2670S2304N128 r2670S2432N128
private theorem r2670S2560N148 : Budget r2670Packed 2670 r2670Den 2560 148 2116 := @join r2670Packed 2670 r2670Den 2560 128 20 2109 7 r2670S2560N128 r2670S2688N20
private theorem r2670S2304N404 : Budget r2670Packed 2670 r2670Den 2304 404 2690 := @join r2670Packed 2670 r2670Den 2304 256 148 574 2116 r2670S2304N256 r2670S2560N148
theorem r2670Part3 : Budget r2670Packed 2670 r2670Den 2304 404 2690 := r2670S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
