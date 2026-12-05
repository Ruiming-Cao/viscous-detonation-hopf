import Round2uBatch2227Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2227G144 : Budget r2227Packed 2227 r2227Den 2304 16 3 := by decide +kernel
private theorem r2227G145 : Budget r2227Packed 2227 r2227Den 2320 16 2 := by decide +kernel
private theorem r2227G146 : Budget r2227Packed 2227 r2227Den 2336 16 1 := by decide +kernel
private theorem r2227G147 : Budget r2227Packed 2227 r2227Den 2352 16 1 := by decide +kernel
private theorem r2227G148 : Budget r2227Packed 2227 r2227Den 2368 16 1 := by decide +kernel
private theorem r2227G149 : Budget r2227Packed 2227 r2227Den 2384 16 1 := by decide +kernel
private theorem r2227G150 : Budget r2227Packed 2227 r2227Den 2400 16 1 := by decide +kernel
private theorem r2227G151 : Budget r2227Packed 2227 r2227Den 2416 16 1 := by decide +kernel
private theorem r2227G152 : Budget r2227Packed 2227 r2227Den 2432 16 1 := by decide +kernel
private theorem r2227G153 : Budget r2227Packed 2227 r2227Den 2448 16 1 := by decide +kernel
private theorem r2227G154 : Budget r2227Packed 2227 r2227Den 2464 16 1 := by decide +kernel
private theorem r2227G155 : Budget r2227Packed 2227 r2227Den 2480 16 1 := by decide +kernel
private theorem r2227G156 : Budget r2227Packed 2227 r2227Den 2496 16 1 := by decide +kernel
private theorem r2227G157 : Budget r2227Packed 2227 r2227Den 2512 16 1 := by decide +kernel
private theorem r2227G158 : Budget r2227Packed 2227 r2227Den 2528 16 1 := by decide +kernel
private theorem r2227G159 : Budget r2227Packed 2227 r2227Den 2544 16 1 := by decide +kernel
private theorem r2227G160 : Budget r2227Packed 2227 r2227Den 2560 16 1 := by decide +kernel
private theorem r2227G161 : Budget r2227Packed 2227 r2227Den 2576 16 1 := by decide +kernel
private theorem r2227G162 : Budget r2227Packed 2227 r2227Den 2592 16 1 := by decide +kernel
private theorem r2227G163 : Budget r2227Packed 2227 r2227Den 2608 16 1 := by decide +kernel
private theorem r2227G164 : Budget r2227Packed 2227 r2227Den 2624 16 1 := by decide +kernel
private theorem r2227G165 : Budget r2227Packed 2227 r2227Den 2640 16 1 := by decide +kernel
private theorem r2227G166 : Budget r2227Packed 2227 r2227Den 2656 16 1 := by decide +kernel
private theorem r2227G167 : Budget r2227Packed 2227 r2227Den 2672 16 1 := by decide +kernel
private theorem r2227G168 : Budget r2227Packed 2227 r2227Den 2688 16 1 := by decide +kernel
private theorem r2227G169 : Budget r2227Packed 2227 r2227Den 2704 4 0 := by decide +kernel
private theorem r2227S2304N32 : Budget r2227Packed 2227 r2227Den 2304 32 5 := @join r2227Packed 2227 r2227Den 2304 16 16 3 2 r2227G144 r2227G145
private theorem r2227S2336N32 : Budget r2227Packed 2227 r2227Den 2336 32 2 := @join r2227Packed 2227 r2227Den 2336 16 16 1 1 r2227G146 r2227G147
private theorem r2227S2368N32 : Budget r2227Packed 2227 r2227Den 2368 32 2 := @join r2227Packed 2227 r2227Den 2368 16 16 1 1 r2227G148 r2227G149
private theorem r2227S2400N32 : Budget r2227Packed 2227 r2227Den 2400 32 2 := @join r2227Packed 2227 r2227Den 2400 16 16 1 1 r2227G150 r2227G151
private theorem r2227S2432N32 : Budget r2227Packed 2227 r2227Den 2432 32 2 := @join r2227Packed 2227 r2227Den 2432 16 16 1 1 r2227G152 r2227G153
private theorem r2227S2464N32 : Budget r2227Packed 2227 r2227Den 2464 32 2 := @join r2227Packed 2227 r2227Den 2464 16 16 1 1 r2227G154 r2227G155
private theorem r2227S2496N32 : Budget r2227Packed 2227 r2227Den 2496 32 2 := @join r2227Packed 2227 r2227Den 2496 16 16 1 1 r2227G156 r2227G157
private theorem r2227S2528N32 : Budget r2227Packed 2227 r2227Den 2528 32 2 := @join r2227Packed 2227 r2227Den 2528 16 16 1 1 r2227G158 r2227G159
private theorem r2227S2560N32 : Budget r2227Packed 2227 r2227Den 2560 32 2 := @join r2227Packed 2227 r2227Den 2560 16 16 1 1 r2227G160 r2227G161
private theorem r2227S2592N32 : Budget r2227Packed 2227 r2227Den 2592 32 2 := @join r2227Packed 2227 r2227Den 2592 16 16 1 1 r2227G162 r2227G163
private theorem r2227S2624N32 : Budget r2227Packed 2227 r2227Den 2624 32 2 := @join r2227Packed 2227 r2227Den 2624 16 16 1 1 r2227G164 r2227G165
private theorem r2227S2656N32 : Budget r2227Packed 2227 r2227Den 2656 32 2 := @join r2227Packed 2227 r2227Den 2656 16 16 1 1 r2227G166 r2227G167
private theorem r2227S2688N20 : Budget r2227Packed 2227 r2227Den 2688 20 1 := @join r2227Packed 2227 r2227Den 2688 16 4 1 0 r2227G168 r2227G169
private theorem r2227S2304N64 : Budget r2227Packed 2227 r2227Den 2304 64 7 := @join r2227Packed 2227 r2227Den 2304 32 32 5 2 r2227S2304N32 r2227S2336N32
private theorem r2227S2368N64 : Budget r2227Packed 2227 r2227Den 2368 64 4 := @join r2227Packed 2227 r2227Den 2368 32 32 2 2 r2227S2368N32 r2227S2400N32
private theorem r2227S2432N64 : Budget r2227Packed 2227 r2227Den 2432 64 4 := @join r2227Packed 2227 r2227Den 2432 32 32 2 2 r2227S2432N32 r2227S2464N32
private theorem r2227S2496N64 : Budget r2227Packed 2227 r2227Den 2496 64 4 := @join r2227Packed 2227 r2227Den 2496 32 32 2 2 r2227S2496N32 r2227S2528N32
private theorem r2227S2560N64 : Budget r2227Packed 2227 r2227Den 2560 64 4 := @join r2227Packed 2227 r2227Den 2560 32 32 2 2 r2227S2560N32 r2227S2592N32
private theorem r2227S2624N64 : Budget r2227Packed 2227 r2227Den 2624 64 4 := @join r2227Packed 2227 r2227Den 2624 32 32 2 2 r2227S2624N32 r2227S2656N32
private theorem r2227S2304N128 : Budget r2227Packed 2227 r2227Den 2304 128 11 := @join r2227Packed 2227 r2227Den 2304 64 64 7 4 r2227S2304N64 r2227S2368N64
private theorem r2227S2432N128 : Budget r2227Packed 2227 r2227Den 2432 128 8 := @join r2227Packed 2227 r2227Den 2432 64 64 4 4 r2227S2432N64 r2227S2496N64
private theorem r2227S2560N128 : Budget r2227Packed 2227 r2227Den 2560 128 8 := @join r2227Packed 2227 r2227Den 2560 64 64 4 4 r2227S2560N64 r2227S2624N64
private theorem r2227S2304N256 : Budget r2227Packed 2227 r2227Den 2304 256 19 := @join r2227Packed 2227 r2227Den 2304 128 128 11 8 r2227S2304N128 r2227S2432N128
private theorem r2227S2560N148 : Budget r2227Packed 2227 r2227Den 2560 148 9 := @join r2227Packed 2227 r2227Den 2560 128 20 8 1 r2227S2560N128 r2227S2688N20
private theorem r2227S2304N404 : Budget r2227Packed 2227 r2227Den 2304 404 28 := @join r2227Packed 2227 r2227Den 2304 256 148 19 9 r2227S2304N256 r2227S2560N148
theorem r2227Part3 : Budget r2227Packed 2227 r2227Den 2304 404 28 := r2227S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
