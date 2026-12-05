import Round2uBatch2165Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2165G144 : Budget r2165Packed 2165 r2165Den 2304 16 1 := by decide +kernel
private theorem r2165G145 : Budget r2165Packed 2165 r2165Den 2320 16 1 := by decide +kernel
private theorem r2165G146 : Budget r2165Packed 2165 r2165Den 2336 16 1 := by decide +kernel
private theorem r2165G147 : Budget r2165Packed 2165 r2165Den 2352 16 1 := by decide +kernel
private theorem r2165G148 : Budget r2165Packed 2165 r2165Den 2368 16 1 := by decide +kernel
private theorem r2165G149 : Budget r2165Packed 2165 r2165Den 2384 16 1 := by decide +kernel
private theorem r2165G150 : Budget r2165Packed 2165 r2165Den 2400 16 1 := by decide +kernel
private theorem r2165G151 : Budget r2165Packed 2165 r2165Den 2416 16 1 := by decide +kernel
private theorem r2165G152 : Budget r2165Packed 2165 r2165Den 2432 16 1 := by decide +kernel
private theorem r2165G153 : Budget r2165Packed 2165 r2165Den 2448 16 1 := by decide +kernel
private theorem r2165G154 : Budget r2165Packed 2165 r2165Den 2464 16 1 := by decide +kernel
private theorem r2165G155 : Budget r2165Packed 2165 r2165Den 2480 16 1 := by decide +kernel
private theorem r2165G156 : Budget r2165Packed 2165 r2165Den 2496 16 1 := by decide +kernel
private theorem r2165G157 : Budget r2165Packed 2165 r2165Den 2512 16 1 := by decide +kernel
private theorem r2165G158 : Budget r2165Packed 2165 r2165Den 2528 16 1 := by decide +kernel
private theorem r2165G159 : Budget r2165Packed 2165 r2165Den 2544 16 1 := by decide +kernel
private theorem r2165G160 : Budget r2165Packed 2165 r2165Den 2560 16 1 := by decide +kernel
private theorem r2165G161 : Budget r2165Packed 2165 r2165Den 2576 16 1 := by decide +kernel
private theorem r2165G162 : Budget r2165Packed 2165 r2165Den 2592 16 1 := by decide +kernel
private theorem r2165G163 : Budget r2165Packed 2165 r2165Den 2608 16 1 := by decide +kernel
private theorem r2165G164 : Budget r2165Packed 2165 r2165Den 2624 16 1 := by decide +kernel
private theorem r2165G165 : Budget r2165Packed 2165 r2165Den 2640 16 1 := by decide +kernel
private theorem r2165G166 : Budget r2165Packed 2165 r2165Den 2656 16 1 := by decide +kernel
private theorem r2165G167 : Budget r2165Packed 2165 r2165Den 2672 16 1 := by decide +kernel
private theorem r2165G168 : Budget r2165Packed 2165 r2165Den 2688 16 1 := by decide +kernel
private theorem r2165G169 : Budget r2165Packed 2165 r2165Den 2704 4 0 := by decide +kernel
private theorem r2165S2304N32 : Budget r2165Packed 2165 r2165Den 2304 32 2 := @join r2165Packed 2165 r2165Den 2304 16 16 1 1 r2165G144 r2165G145
private theorem r2165S2336N32 : Budget r2165Packed 2165 r2165Den 2336 32 2 := @join r2165Packed 2165 r2165Den 2336 16 16 1 1 r2165G146 r2165G147
private theorem r2165S2368N32 : Budget r2165Packed 2165 r2165Den 2368 32 2 := @join r2165Packed 2165 r2165Den 2368 16 16 1 1 r2165G148 r2165G149
private theorem r2165S2400N32 : Budget r2165Packed 2165 r2165Den 2400 32 2 := @join r2165Packed 2165 r2165Den 2400 16 16 1 1 r2165G150 r2165G151
private theorem r2165S2432N32 : Budget r2165Packed 2165 r2165Den 2432 32 2 := @join r2165Packed 2165 r2165Den 2432 16 16 1 1 r2165G152 r2165G153
private theorem r2165S2464N32 : Budget r2165Packed 2165 r2165Den 2464 32 2 := @join r2165Packed 2165 r2165Den 2464 16 16 1 1 r2165G154 r2165G155
private theorem r2165S2496N32 : Budget r2165Packed 2165 r2165Den 2496 32 2 := @join r2165Packed 2165 r2165Den 2496 16 16 1 1 r2165G156 r2165G157
private theorem r2165S2528N32 : Budget r2165Packed 2165 r2165Den 2528 32 2 := @join r2165Packed 2165 r2165Den 2528 16 16 1 1 r2165G158 r2165G159
private theorem r2165S2560N32 : Budget r2165Packed 2165 r2165Den 2560 32 2 := @join r2165Packed 2165 r2165Den 2560 16 16 1 1 r2165G160 r2165G161
private theorem r2165S2592N32 : Budget r2165Packed 2165 r2165Den 2592 32 2 := @join r2165Packed 2165 r2165Den 2592 16 16 1 1 r2165G162 r2165G163
private theorem r2165S2624N32 : Budget r2165Packed 2165 r2165Den 2624 32 2 := @join r2165Packed 2165 r2165Den 2624 16 16 1 1 r2165G164 r2165G165
private theorem r2165S2656N32 : Budget r2165Packed 2165 r2165Den 2656 32 2 := @join r2165Packed 2165 r2165Den 2656 16 16 1 1 r2165G166 r2165G167
private theorem r2165S2688N20 : Budget r2165Packed 2165 r2165Den 2688 20 1 := @join r2165Packed 2165 r2165Den 2688 16 4 1 0 r2165G168 r2165G169
private theorem r2165S2304N64 : Budget r2165Packed 2165 r2165Den 2304 64 4 := @join r2165Packed 2165 r2165Den 2304 32 32 2 2 r2165S2304N32 r2165S2336N32
private theorem r2165S2368N64 : Budget r2165Packed 2165 r2165Den 2368 64 4 := @join r2165Packed 2165 r2165Den 2368 32 32 2 2 r2165S2368N32 r2165S2400N32
private theorem r2165S2432N64 : Budget r2165Packed 2165 r2165Den 2432 64 4 := @join r2165Packed 2165 r2165Den 2432 32 32 2 2 r2165S2432N32 r2165S2464N32
private theorem r2165S2496N64 : Budget r2165Packed 2165 r2165Den 2496 64 4 := @join r2165Packed 2165 r2165Den 2496 32 32 2 2 r2165S2496N32 r2165S2528N32
private theorem r2165S2560N64 : Budget r2165Packed 2165 r2165Den 2560 64 4 := @join r2165Packed 2165 r2165Den 2560 32 32 2 2 r2165S2560N32 r2165S2592N32
private theorem r2165S2624N64 : Budget r2165Packed 2165 r2165Den 2624 64 4 := @join r2165Packed 2165 r2165Den 2624 32 32 2 2 r2165S2624N32 r2165S2656N32
private theorem r2165S2304N128 : Budget r2165Packed 2165 r2165Den 2304 128 8 := @join r2165Packed 2165 r2165Den 2304 64 64 4 4 r2165S2304N64 r2165S2368N64
private theorem r2165S2432N128 : Budget r2165Packed 2165 r2165Den 2432 128 8 := @join r2165Packed 2165 r2165Den 2432 64 64 4 4 r2165S2432N64 r2165S2496N64
private theorem r2165S2560N128 : Budget r2165Packed 2165 r2165Den 2560 128 8 := @join r2165Packed 2165 r2165Den 2560 64 64 4 4 r2165S2560N64 r2165S2624N64
private theorem r2165S2304N256 : Budget r2165Packed 2165 r2165Den 2304 256 16 := @join r2165Packed 2165 r2165Den 2304 128 128 8 8 r2165S2304N128 r2165S2432N128
private theorem r2165S2560N148 : Budget r2165Packed 2165 r2165Den 2560 148 9 := @join r2165Packed 2165 r2165Den 2560 128 20 8 1 r2165S2560N128 r2165S2688N20
private theorem r2165S2304N404 : Budget r2165Packed 2165 r2165Den 2304 404 25 := @join r2165Packed 2165 r2165Den 2304 256 148 16 9 r2165S2304N256 r2165S2560N148
theorem r2165Part3 : Budget r2165Packed 2165 r2165Den 2304 404 25 := r2165S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
