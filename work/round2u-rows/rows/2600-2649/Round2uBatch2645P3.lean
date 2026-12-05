import Round2uBatch2645Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2645G144 : Budget r2645Packed 2645 r2645Den 2304 16 1 := by decide +kernel
private theorem r2645G145 : Budget r2645Packed 2645 r2645Den 2320 16 1 := by decide +kernel
private theorem r2645G146 : Budget r2645Packed 2645 r2645Den 2336 16 1 := by decide +kernel
private theorem r2645G147 : Budget r2645Packed 2645 r2645Den 2352 16 1 := by decide +kernel
private theorem r2645G148 : Budget r2645Packed 2645 r2645Den 2368 16 1 := by decide +kernel
private theorem r2645G149 : Budget r2645Packed 2645 r2645Den 2384 16 42 := by decide +kernel
private theorem r2645G150 : Budget r2645Packed 2645 r2645Den 2400 16 46 := by decide +kernel
private theorem r2645G151 : Budget r2645Packed 2645 r2645Den 2416 16 36 := by decide +kernel
private theorem r2645G152 : Budget r2645Packed 2645 r2645Den 2432 16 24 := by decide +kernel
private theorem r2645G153 : Budget r2645Packed 2645 r2645Den 2448 16 14 := by decide +kernel
private theorem r2645G154 : Budget r2645Packed 2645 r2645Den 2464 16 12 := by decide +kernel
private theorem r2645G155 : Budget r2645Packed 2645 r2645Den 2480 16 16 := by decide +kernel
private theorem r2645G156 : Budget r2645Packed 2645 r2645Den 2496 16 41 := by decide +kernel
private theorem r2645G157 : Budget r2645Packed 2645 r2645Den 2512 16 31 := by decide +kernel
private theorem r2645G158 : Budget r2645Packed 2645 r2645Den 2528 16 27 := by decide +kernel
private theorem r2645G159 : Budget r2645Packed 2645 r2645Den 2544 16 58 := by decide +kernel
private theorem r2645G160 : Budget r2645Packed 2645 r2645Den 2560 16 68 := by decide +kernel
private theorem r2645G161 : Budget r2645Packed 2645 r2645Den 2576 16 34 := by decide +kernel
private theorem r2645G162 : Budget r2645Packed 2645 r2645Den 2592 16 80 := by decide +kernel
private theorem r2645G163 : Budget r2645Packed 2645 r2645Den 2608 16 76 := by decide +kernel
private theorem r2645G164 : Budget r2645Packed 2645 r2645Den 2624 16 112 := by decide +kernel
private theorem r2645G165 : Budget r2645Packed 2645 r2645Den 2640 16 92 := by decide +kernel
private theorem r2645G166 : Budget r2645Packed 2645 r2645Den 2656 16 189 := by decide +kernel
private theorem r2645G167 : Budget r2645Packed 2645 r2645Den 2672 16 110 := by decide +kernel
private theorem r2645G168 : Budget r2645Packed 2645 r2645Den 2688 16 3 := by decide +kernel
private theorem r2645G169 : Budget r2645Packed 2645 r2645Den 2704 4 0 := by decide +kernel
private theorem r2645S2304N32 : Budget r2645Packed 2645 r2645Den 2304 32 2 := @join r2645Packed 2645 r2645Den 2304 16 16 1 1 r2645G144 r2645G145
private theorem r2645S2336N32 : Budget r2645Packed 2645 r2645Den 2336 32 2 := @join r2645Packed 2645 r2645Den 2336 16 16 1 1 r2645G146 r2645G147
private theorem r2645S2368N32 : Budget r2645Packed 2645 r2645Den 2368 32 43 := @join r2645Packed 2645 r2645Den 2368 16 16 1 42 r2645G148 r2645G149
private theorem r2645S2400N32 : Budget r2645Packed 2645 r2645Den 2400 32 82 := @join r2645Packed 2645 r2645Den 2400 16 16 46 36 r2645G150 r2645G151
private theorem r2645S2432N32 : Budget r2645Packed 2645 r2645Den 2432 32 38 := @join r2645Packed 2645 r2645Den 2432 16 16 24 14 r2645G152 r2645G153
private theorem r2645S2464N32 : Budget r2645Packed 2645 r2645Den 2464 32 28 := @join r2645Packed 2645 r2645Den 2464 16 16 12 16 r2645G154 r2645G155
private theorem r2645S2496N32 : Budget r2645Packed 2645 r2645Den 2496 32 72 := @join r2645Packed 2645 r2645Den 2496 16 16 41 31 r2645G156 r2645G157
private theorem r2645S2528N32 : Budget r2645Packed 2645 r2645Den 2528 32 85 := @join r2645Packed 2645 r2645Den 2528 16 16 27 58 r2645G158 r2645G159
private theorem r2645S2560N32 : Budget r2645Packed 2645 r2645Den 2560 32 102 := @join r2645Packed 2645 r2645Den 2560 16 16 68 34 r2645G160 r2645G161
private theorem r2645S2592N32 : Budget r2645Packed 2645 r2645Den 2592 32 156 := @join r2645Packed 2645 r2645Den 2592 16 16 80 76 r2645G162 r2645G163
private theorem r2645S2624N32 : Budget r2645Packed 2645 r2645Den 2624 32 204 := @join r2645Packed 2645 r2645Den 2624 16 16 112 92 r2645G164 r2645G165
private theorem r2645S2656N32 : Budget r2645Packed 2645 r2645Den 2656 32 299 := @join r2645Packed 2645 r2645Den 2656 16 16 189 110 r2645G166 r2645G167
private theorem r2645S2688N20 : Budget r2645Packed 2645 r2645Den 2688 20 3 := @join r2645Packed 2645 r2645Den 2688 16 4 3 0 r2645G168 r2645G169
private theorem r2645S2304N64 : Budget r2645Packed 2645 r2645Den 2304 64 4 := @join r2645Packed 2645 r2645Den 2304 32 32 2 2 r2645S2304N32 r2645S2336N32
private theorem r2645S2368N64 : Budget r2645Packed 2645 r2645Den 2368 64 125 := @join r2645Packed 2645 r2645Den 2368 32 32 43 82 r2645S2368N32 r2645S2400N32
private theorem r2645S2432N64 : Budget r2645Packed 2645 r2645Den 2432 64 66 := @join r2645Packed 2645 r2645Den 2432 32 32 38 28 r2645S2432N32 r2645S2464N32
private theorem r2645S2496N64 : Budget r2645Packed 2645 r2645Den 2496 64 157 := @join r2645Packed 2645 r2645Den 2496 32 32 72 85 r2645S2496N32 r2645S2528N32
private theorem r2645S2560N64 : Budget r2645Packed 2645 r2645Den 2560 64 258 := @join r2645Packed 2645 r2645Den 2560 32 32 102 156 r2645S2560N32 r2645S2592N32
private theorem r2645S2624N64 : Budget r2645Packed 2645 r2645Den 2624 64 503 := @join r2645Packed 2645 r2645Den 2624 32 32 204 299 r2645S2624N32 r2645S2656N32
private theorem r2645S2304N128 : Budget r2645Packed 2645 r2645Den 2304 128 129 := @join r2645Packed 2645 r2645Den 2304 64 64 4 125 r2645S2304N64 r2645S2368N64
private theorem r2645S2432N128 : Budget r2645Packed 2645 r2645Den 2432 128 223 := @join r2645Packed 2645 r2645Den 2432 64 64 66 157 r2645S2432N64 r2645S2496N64
private theorem r2645S2560N128 : Budget r2645Packed 2645 r2645Den 2560 128 761 := @join r2645Packed 2645 r2645Den 2560 64 64 258 503 r2645S2560N64 r2645S2624N64
private theorem r2645S2304N256 : Budget r2645Packed 2645 r2645Den 2304 256 352 := @join r2645Packed 2645 r2645Den 2304 128 128 129 223 r2645S2304N128 r2645S2432N128
private theorem r2645S2560N148 : Budget r2645Packed 2645 r2645Den 2560 148 764 := @join r2645Packed 2645 r2645Den 2560 128 20 761 3 r2645S2560N128 r2645S2688N20
private theorem r2645S2304N404 : Budget r2645Packed 2645 r2645Den 2304 404 1116 := @join r2645Packed 2645 r2645Den 2304 256 148 352 764 r2645S2304N256 r2645S2560N148
theorem r2645Part3 : Budget r2645Packed 2645 r2645Den 2304 404 1116 := r2645S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
