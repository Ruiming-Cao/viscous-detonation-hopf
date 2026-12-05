import Round2uBatch2128Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2128G144 : Budget r2128Packed 2128 r2128Den 2304 16 1 := by decide +kernel
private theorem r2128G145 : Budget r2128Packed 2128 r2128Den 2320 16 1 := by decide +kernel
private theorem r2128G146 : Budget r2128Packed 2128 r2128Den 2336 16 1 := by decide +kernel
private theorem r2128G147 : Budget r2128Packed 2128 r2128Den 2352 16 1 := by decide +kernel
private theorem r2128G148 : Budget r2128Packed 2128 r2128Den 2368 16 1 := by decide +kernel
private theorem r2128G149 : Budget r2128Packed 2128 r2128Den 2384 16 1 := by decide +kernel
private theorem r2128G150 : Budget r2128Packed 2128 r2128Den 2400 16 1 := by decide +kernel
private theorem r2128G151 : Budget r2128Packed 2128 r2128Den 2416 16 1 := by decide +kernel
private theorem r2128G152 : Budget r2128Packed 2128 r2128Den 2432 16 1 := by decide +kernel
private theorem r2128G153 : Budget r2128Packed 2128 r2128Den 2448 16 1 := by decide +kernel
private theorem r2128G154 : Budget r2128Packed 2128 r2128Den 2464 16 1 := by decide +kernel
private theorem r2128G155 : Budget r2128Packed 2128 r2128Den 2480 16 1 := by decide +kernel
private theorem r2128G156 : Budget r2128Packed 2128 r2128Den 2496 16 1 := by decide +kernel
private theorem r2128G157 : Budget r2128Packed 2128 r2128Den 2512 16 1 := by decide +kernel
private theorem r2128G158 : Budget r2128Packed 2128 r2128Den 2528 16 1 := by decide +kernel
private theorem r2128G159 : Budget r2128Packed 2128 r2128Den 2544 16 1 := by decide +kernel
private theorem r2128G160 : Budget r2128Packed 2128 r2128Den 2560 16 1 := by decide +kernel
private theorem r2128G161 : Budget r2128Packed 2128 r2128Den 2576 16 1 := by decide +kernel
private theorem r2128G162 : Budget r2128Packed 2128 r2128Den 2592 16 1 := by decide +kernel
private theorem r2128G163 : Budget r2128Packed 2128 r2128Den 2608 16 1 := by decide +kernel
private theorem r2128G164 : Budget r2128Packed 2128 r2128Den 2624 16 1 := by decide +kernel
private theorem r2128G165 : Budget r2128Packed 2128 r2128Den 2640 16 1 := by decide +kernel
private theorem r2128G166 : Budget r2128Packed 2128 r2128Den 2656 16 1 := by decide +kernel
private theorem r2128G167 : Budget r2128Packed 2128 r2128Den 2672 16 1 := by decide +kernel
private theorem r2128G168 : Budget r2128Packed 2128 r2128Den 2688 16 1 := by decide +kernel
private theorem r2128G169 : Budget r2128Packed 2128 r2128Den 2704 4 0 := by decide +kernel
private theorem r2128S2304N32 : Budget r2128Packed 2128 r2128Den 2304 32 2 := @join r2128Packed 2128 r2128Den 2304 16 16 1 1 r2128G144 r2128G145
private theorem r2128S2336N32 : Budget r2128Packed 2128 r2128Den 2336 32 2 := @join r2128Packed 2128 r2128Den 2336 16 16 1 1 r2128G146 r2128G147
private theorem r2128S2368N32 : Budget r2128Packed 2128 r2128Den 2368 32 2 := @join r2128Packed 2128 r2128Den 2368 16 16 1 1 r2128G148 r2128G149
private theorem r2128S2400N32 : Budget r2128Packed 2128 r2128Den 2400 32 2 := @join r2128Packed 2128 r2128Den 2400 16 16 1 1 r2128G150 r2128G151
private theorem r2128S2432N32 : Budget r2128Packed 2128 r2128Den 2432 32 2 := @join r2128Packed 2128 r2128Den 2432 16 16 1 1 r2128G152 r2128G153
private theorem r2128S2464N32 : Budget r2128Packed 2128 r2128Den 2464 32 2 := @join r2128Packed 2128 r2128Den 2464 16 16 1 1 r2128G154 r2128G155
private theorem r2128S2496N32 : Budget r2128Packed 2128 r2128Den 2496 32 2 := @join r2128Packed 2128 r2128Den 2496 16 16 1 1 r2128G156 r2128G157
private theorem r2128S2528N32 : Budget r2128Packed 2128 r2128Den 2528 32 2 := @join r2128Packed 2128 r2128Den 2528 16 16 1 1 r2128G158 r2128G159
private theorem r2128S2560N32 : Budget r2128Packed 2128 r2128Den 2560 32 2 := @join r2128Packed 2128 r2128Den 2560 16 16 1 1 r2128G160 r2128G161
private theorem r2128S2592N32 : Budget r2128Packed 2128 r2128Den 2592 32 2 := @join r2128Packed 2128 r2128Den 2592 16 16 1 1 r2128G162 r2128G163
private theorem r2128S2624N32 : Budget r2128Packed 2128 r2128Den 2624 32 2 := @join r2128Packed 2128 r2128Den 2624 16 16 1 1 r2128G164 r2128G165
private theorem r2128S2656N32 : Budget r2128Packed 2128 r2128Den 2656 32 2 := @join r2128Packed 2128 r2128Den 2656 16 16 1 1 r2128G166 r2128G167
private theorem r2128S2688N20 : Budget r2128Packed 2128 r2128Den 2688 20 1 := @join r2128Packed 2128 r2128Den 2688 16 4 1 0 r2128G168 r2128G169
private theorem r2128S2304N64 : Budget r2128Packed 2128 r2128Den 2304 64 4 := @join r2128Packed 2128 r2128Den 2304 32 32 2 2 r2128S2304N32 r2128S2336N32
private theorem r2128S2368N64 : Budget r2128Packed 2128 r2128Den 2368 64 4 := @join r2128Packed 2128 r2128Den 2368 32 32 2 2 r2128S2368N32 r2128S2400N32
private theorem r2128S2432N64 : Budget r2128Packed 2128 r2128Den 2432 64 4 := @join r2128Packed 2128 r2128Den 2432 32 32 2 2 r2128S2432N32 r2128S2464N32
private theorem r2128S2496N64 : Budget r2128Packed 2128 r2128Den 2496 64 4 := @join r2128Packed 2128 r2128Den 2496 32 32 2 2 r2128S2496N32 r2128S2528N32
private theorem r2128S2560N64 : Budget r2128Packed 2128 r2128Den 2560 64 4 := @join r2128Packed 2128 r2128Den 2560 32 32 2 2 r2128S2560N32 r2128S2592N32
private theorem r2128S2624N64 : Budget r2128Packed 2128 r2128Den 2624 64 4 := @join r2128Packed 2128 r2128Den 2624 32 32 2 2 r2128S2624N32 r2128S2656N32
private theorem r2128S2304N128 : Budget r2128Packed 2128 r2128Den 2304 128 8 := @join r2128Packed 2128 r2128Den 2304 64 64 4 4 r2128S2304N64 r2128S2368N64
private theorem r2128S2432N128 : Budget r2128Packed 2128 r2128Den 2432 128 8 := @join r2128Packed 2128 r2128Den 2432 64 64 4 4 r2128S2432N64 r2128S2496N64
private theorem r2128S2560N128 : Budget r2128Packed 2128 r2128Den 2560 128 8 := @join r2128Packed 2128 r2128Den 2560 64 64 4 4 r2128S2560N64 r2128S2624N64
private theorem r2128S2304N256 : Budget r2128Packed 2128 r2128Den 2304 256 16 := @join r2128Packed 2128 r2128Den 2304 128 128 8 8 r2128S2304N128 r2128S2432N128
private theorem r2128S2560N148 : Budget r2128Packed 2128 r2128Den 2560 148 9 := @join r2128Packed 2128 r2128Den 2560 128 20 8 1 r2128S2560N128 r2128S2688N20
private theorem r2128S2304N404 : Budget r2128Packed 2128 r2128Den 2304 404 25 := @join r2128Packed 2128 r2128Den 2304 256 148 16 9 r2128S2304N256 r2128S2560N148
theorem r2128Part3 : Budget r2128Packed 2128 r2128Den 2304 404 25 := r2128S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
