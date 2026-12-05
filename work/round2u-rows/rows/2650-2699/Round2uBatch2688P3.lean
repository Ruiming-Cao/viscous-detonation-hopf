import Round2uBatch2688Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2688G144 : Budget r2688Packed 2688 r2688Den 2304 16 0 := by decide +kernel
private theorem r2688G145 : Budget r2688Packed 2688 r2688Den 2320 16 0 := by decide +kernel
private theorem r2688G146 : Budget r2688Packed 2688 r2688Den 2336 16 0 := by decide +kernel
private theorem r2688G147 : Budget r2688Packed 2688 r2688Den 2352 16 0 := by decide +kernel
private theorem r2688G148 : Budget r2688Packed 2688 r2688Den 2368 16 0 := by decide +kernel
private theorem r2688G149 : Budget r2688Packed 2688 r2688Den 2384 16 0 := by decide +kernel
private theorem r2688G150 : Budget r2688Packed 2688 r2688Den 2400 16 0 := by decide +kernel
private theorem r2688G151 : Budget r2688Packed 2688 r2688Den 2416 16 0 := by decide +kernel
private theorem r2688G152 : Budget r2688Packed 2688 r2688Den 2432 16 0 := by decide +kernel
private theorem r2688G153 : Budget r2688Packed 2688 r2688Den 2448 16 0 := by decide +kernel
private theorem r2688G154 : Budget r2688Packed 2688 r2688Den 2464 16 0 := by decide +kernel
private theorem r2688G155 : Budget r2688Packed 2688 r2688Den 2480 16 0 := by decide +kernel
private theorem r2688G156 : Budget r2688Packed 2688 r2688Den 2496 16 0 := by decide +kernel
private theorem r2688G157 : Budget r2688Packed 2688 r2688Den 2512 16 0 := by decide +kernel
private theorem r2688G158 : Budget r2688Packed 2688 r2688Den 2528 16 0 := by decide +kernel
private theorem r2688G159 : Budget r2688Packed 2688 r2688Den 2544 16 0 := by decide +kernel
private theorem r2688G160 : Budget r2688Packed 2688 r2688Den 2560 16 0 := by decide +kernel
private theorem r2688G161 : Budget r2688Packed 2688 r2688Den 2576 16 0 := by decide +kernel
private theorem r2688G162 : Budget r2688Packed 2688 r2688Den 2592 16 0 := by decide +kernel
private theorem r2688G163 : Budget r2688Packed 2688 r2688Den 2608 16 0 := by decide +kernel
private theorem r2688G164 : Budget r2688Packed 2688 r2688Den 2624 16 0 := by decide +kernel
private theorem r2688G165 : Budget r2688Packed 2688 r2688Den 2640 16 0 := by decide +kernel
private theorem r2688G166 : Budget r2688Packed 2688 r2688Den 2656 16 0 := by decide +kernel
private theorem r2688G167 : Budget r2688Packed 2688 r2688Den 2672 16 0 := by decide +kernel
private theorem r2688G168 : Budget r2688Packed 2688 r2688Den 2688 16 0 := by decide +kernel
private theorem r2688G169 : Budget r2688Packed 2688 r2688Den 2704 4 0 := by decide +kernel
private theorem r2688S2304N32 : Budget r2688Packed 2688 r2688Den 2304 32 0 := @join r2688Packed 2688 r2688Den 2304 16 16 0 0 r2688G144 r2688G145
private theorem r2688S2336N32 : Budget r2688Packed 2688 r2688Den 2336 32 0 := @join r2688Packed 2688 r2688Den 2336 16 16 0 0 r2688G146 r2688G147
private theorem r2688S2368N32 : Budget r2688Packed 2688 r2688Den 2368 32 0 := @join r2688Packed 2688 r2688Den 2368 16 16 0 0 r2688G148 r2688G149
private theorem r2688S2400N32 : Budget r2688Packed 2688 r2688Den 2400 32 0 := @join r2688Packed 2688 r2688Den 2400 16 16 0 0 r2688G150 r2688G151
private theorem r2688S2432N32 : Budget r2688Packed 2688 r2688Den 2432 32 0 := @join r2688Packed 2688 r2688Den 2432 16 16 0 0 r2688G152 r2688G153
private theorem r2688S2464N32 : Budget r2688Packed 2688 r2688Den 2464 32 0 := @join r2688Packed 2688 r2688Den 2464 16 16 0 0 r2688G154 r2688G155
private theorem r2688S2496N32 : Budget r2688Packed 2688 r2688Den 2496 32 0 := @join r2688Packed 2688 r2688Den 2496 16 16 0 0 r2688G156 r2688G157
private theorem r2688S2528N32 : Budget r2688Packed 2688 r2688Den 2528 32 0 := @join r2688Packed 2688 r2688Den 2528 16 16 0 0 r2688G158 r2688G159
private theorem r2688S2560N32 : Budget r2688Packed 2688 r2688Den 2560 32 0 := @join r2688Packed 2688 r2688Den 2560 16 16 0 0 r2688G160 r2688G161
private theorem r2688S2592N32 : Budget r2688Packed 2688 r2688Den 2592 32 0 := @join r2688Packed 2688 r2688Den 2592 16 16 0 0 r2688G162 r2688G163
private theorem r2688S2624N32 : Budget r2688Packed 2688 r2688Den 2624 32 0 := @join r2688Packed 2688 r2688Den 2624 16 16 0 0 r2688G164 r2688G165
private theorem r2688S2656N32 : Budget r2688Packed 2688 r2688Den 2656 32 0 := @join r2688Packed 2688 r2688Den 2656 16 16 0 0 r2688G166 r2688G167
private theorem r2688S2688N20 : Budget r2688Packed 2688 r2688Den 2688 20 0 := @join r2688Packed 2688 r2688Den 2688 16 4 0 0 r2688G168 r2688G169
private theorem r2688S2304N64 : Budget r2688Packed 2688 r2688Den 2304 64 0 := @join r2688Packed 2688 r2688Den 2304 32 32 0 0 r2688S2304N32 r2688S2336N32
private theorem r2688S2368N64 : Budget r2688Packed 2688 r2688Den 2368 64 0 := @join r2688Packed 2688 r2688Den 2368 32 32 0 0 r2688S2368N32 r2688S2400N32
private theorem r2688S2432N64 : Budget r2688Packed 2688 r2688Den 2432 64 0 := @join r2688Packed 2688 r2688Den 2432 32 32 0 0 r2688S2432N32 r2688S2464N32
private theorem r2688S2496N64 : Budget r2688Packed 2688 r2688Den 2496 64 0 := @join r2688Packed 2688 r2688Den 2496 32 32 0 0 r2688S2496N32 r2688S2528N32
private theorem r2688S2560N64 : Budget r2688Packed 2688 r2688Den 2560 64 0 := @join r2688Packed 2688 r2688Den 2560 32 32 0 0 r2688S2560N32 r2688S2592N32
private theorem r2688S2624N64 : Budget r2688Packed 2688 r2688Den 2624 64 0 := @join r2688Packed 2688 r2688Den 2624 32 32 0 0 r2688S2624N32 r2688S2656N32
private theorem r2688S2304N128 : Budget r2688Packed 2688 r2688Den 2304 128 0 := @join r2688Packed 2688 r2688Den 2304 64 64 0 0 r2688S2304N64 r2688S2368N64
private theorem r2688S2432N128 : Budget r2688Packed 2688 r2688Den 2432 128 0 := @join r2688Packed 2688 r2688Den 2432 64 64 0 0 r2688S2432N64 r2688S2496N64
private theorem r2688S2560N128 : Budget r2688Packed 2688 r2688Den 2560 128 0 := @join r2688Packed 2688 r2688Den 2560 64 64 0 0 r2688S2560N64 r2688S2624N64
private theorem r2688S2304N256 : Budget r2688Packed 2688 r2688Den 2304 256 0 := @join r2688Packed 2688 r2688Den 2304 128 128 0 0 r2688S2304N128 r2688S2432N128
private theorem r2688S2560N148 : Budget r2688Packed 2688 r2688Den 2560 148 0 := @join r2688Packed 2688 r2688Den 2560 128 20 0 0 r2688S2560N128 r2688S2688N20
private theorem r2688S2304N404 : Budget r2688Packed 2688 r2688Den 2304 404 0 := @join r2688Packed 2688 r2688Den 2304 256 148 0 0 r2688S2304N256 r2688S2560N148
theorem r2688Part3 : Budget r2688Packed 2688 r2688Den 2304 404 0 := r2688S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
