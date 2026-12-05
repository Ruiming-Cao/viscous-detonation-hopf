import Round2uBatch0847Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0847G144 : Budget r0847Packed 847 r0847Den 2304 16 1 := by decide +kernel
private theorem r0847G145 : Budget r0847Packed 847 r0847Den 2320 16 1 := by decide +kernel
private theorem r0847G146 : Budget r0847Packed 847 r0847Den 2336 16 1 := by decide +kernel
private theorem r0847G147 : Budget r0847Packed 847 r0847Den 2352 16 1 := by decide +kernel
private theorem r0847G148 : Budget r0847Packed 847 r0847Den 2368 16 1 := by decide +kernel
private theorem r0847G149 : Budget r0847Packed 847 r0847Den 2384 16 1 := by decide +kernel
private theorem r0847G150 : Budget r0847Packed 847 r0847Den 2400 16 1 := by decide +kernel
private theorem r0847G151 : Budget r0847Packed 847 r0847Den 2416 16 1 := by decide +kernel
private theorem r0847G152 : Budget r0847Packed 847 r0847Den 2432 16 1 := by decide +kernel
private theorem r0847G153 : Budget r0847Packed 847 r0847Den 2448 16 1 := by decide +kernel
private theorem r0847G154 : Budget r0847Packed 847 r0847Den 2464 16 1 := by decide +kernel
private theorem r0847G155 : Budget r0847Packed 847 r0847Den 2480 16 1 := by decide +kernel
private theorem r0847G156 : Budget r0847Packed 847 r0847Den 2496 16 1 := by decide +kernel
private theorem r0847G157 : Budget r0847Packed 847 r0847Den 2512 16 1 := by decide +kernel
private theorem r0847G158 : Budget r0847Packed 847 r0847Den 2528 16 1 := by decide +kernel
private theorem r0847G159 : Budget r0847Packed 847 r0847Den 2544 16 1 := by decide +kernel
private theorem r0847G160 : Budget r0847Packed 847 r0847Den 2560 16 1 := by decide +kernel
private theorem r0847G161 : Budget r0847Packed 847 r0847Den 2576 16 1 := by decide +kernel
private theorem r0847G162 : Budget r0847Packed 847 r0847Den 2592 16 1 := by decide +kernel
private theorem r0847G163 : Budget r0847Packed 847 r0847Den 2608 16 1 := by decide +kernel
private theorem r0847G164 : Budget r0847Packed 847 r0847Den 2624 16 1 := by decide +kernel
private theorem r0847G165 : Budget r0847Packed 847 r0847Den 2640 16 1 := by decide +kernel
private theorem r0847G166 : Budget r0847Packed 847 r0847Den 2656 16 1 := by decide +kernel
private theorem r0847G167 : Budget r0847Packed 847 r0847Den 2672 16 1 := by decide +kernel
private theorem r0847G168 : Budget r0847Packed 847 r0847Den 2688 16 1 := by decide +kernel
private theorem r0847G169 : Budget r0847Packed 847 r0847Den 2704 4 0 := by decide +kernel
private theorem r0847S2304N32 : Budget r0847Packed 847 r0847Den 2304 32 2 := @join r0847Packed 847 r0847Den 2304 16 16 1 1 r0847G144 r0847G145
private theorem r0847S2336N32 : Budget r0847Packed 847 r0847Den 2336 32 2 := @join r0847Packed 847 r0847Den 2336 16 16 1 1 r0847G146 r0847G147
private theorem r0847S2368N32 : Budget r0847Packed 847 r0847Den 2368 32 2 := @join r0847Packed 847 r0847Den 2368 16 16 1 1 r0847G148 r0847G149
private theorem r0847S2400N32 : Budget r0847Packed 847 r0847Den 2400 32 2 := @join r0847Packed 847 r0847Den 2400 16 16 1 1 r0847G150 r0847G151
private theorem r0847S2432N32 : Budget r0847Packed 847 r0847Den 2432 32 2 := @join r0847Packed 847 r0847Den 2432 16 16 1 1 r0847G152 r0847G153
private theorem r0847S2464N32 : Budget r0847Packed 847 r0847Den 2464 32 2 := @join r0847Packed 847 r0847Den 2464 16 16 1 1 r0847G154 r0847G155
private theorem r0847S2496N32 : Budget r0847Packed 847 r0847Den 2496 32 2 := @join r0847Packed 847 r0847Den 2496 16 16 1 1 r0847G156 r0847G157
private theorem r0847S2528N32 : Budget r0847Packed 847 r0847Den 2528 32 2 := @join r0847Packed 847 r0847Den 2528 16 16 1 1 r0847G158 r0847G159
private theorem r0847S2560N32 : Budget r0847Packed 847 r0847Den 2560 32 2 := @join r0847Packed 847 r0847Den 2560 16 16 1 1 r0847G160 r0847G161
private theorem r0847S2592N32 : Budget r0847Packed 847 r0847Den 2592 32 2 := @join r0847Packed 847 r0847Den 2592 16 16 1 1 r0847G162 r0847G163
private theorem r0847S2624N32 : Budget r0847Packed 847 r0847Den 2624 32 2 := @join r0847Packed 847 r0847Den 2624 16 16 1 1 r0847G164 r0847G165
private theorem r0847S2656N32 : Budget r0847Packed 847 r0847Den 2656 32 2 := @join r0847Packed 847 r0847Den 2656 16 16 1 1 r0847G166 r0847G167
private theorem r0847S2688N20 : Budget r0847Packed 847 r0847Den 2688 20 1 := @join r0847Packed 847 r0847Den 2688 16 4 1 0 r0847G168 r0847G169
private theorem r0847S2304N64 : Budget r0847Packed 847 r0847Den 2304 64 4 := @join r0847Packed 847 r0847Den 2304 32 32 2 2 r0847S2304N32 r0847S2336N32
private theorem r0847S2368N64 : Budget r0847Packed 847 r0847Den 2368 64 4 := @join r0847Packed 847 r0847Den 2368 32 32 2 2 r0847S2368N32 r0847S2400N32
private theorem r0847S2432N64 : Budget r0847Packed 847 r0847Den 2432 64 4 := @join r0847Packed 847 r0847Den 2432 32 32 2 2 r0847S2432N32 r0847S2464N32
private theorem r0847S2496N64 : Budget r0847Packed 847 r0847Den 2496 64 4 := @join r0847Packed 847 r0847Den 2496 32 32 2 2 r0847S2496N32 r0847S2528N32
private theorem r0847S2560N64 : Budget r0847Packed 847 r0847Den 2560 64 4 := @join r0847Packed 847 r0847Den 2560 32 32 2 2 r0847S2560N32 r0847S2592N32
private theorem r0847S2624N64 : Budget r0847Packed 847 r0847Den 2624 64 4 := @join r0847Packed 847 r0847Den 2624 32 32 2 2 r0847S2624N32 r0847S2656N32
private theorem r0847S2304N128 : Budget r0847Packed 847 r0847Den 2304 128 8 := @join r0847Packed 847 r0847Den 2304 64 64 4 4 r0847S2304N64 r0847S2368N64
private theorem r0847S2432N128 : Budget r0847Packed 847 r0847Den 2432 128 8 := @join r0847Packed 847 r0847Den 2432 64 64 4 4 r0847S2432N64 r0847S2496N64
private theorem r0847S2560N128 : Budget r0847Packed 847 r0847Den 2560 128 8 := @join r0847Packed 847 r0847Den 2560 64 64 4 4 r0847S2560N64 r0847S2624N64
private theorem r0847S2304N256 : Budget r0847Packed 847 r0847Den 2304 256 16 := @join r0847Packed 847 r0847Den 2304 128 128 8 8 r0847S2304N128 r0847S2432N128
private theorem r0847S2560N148 : Budget r0847Packed 847 r0847Den 2560 148 9 := @join r0847Packed 847 r0847Den 2560 128 20 8 1 r0847S2560N128 r0847S2688N20
private theorem r0847S2304N404 : Budget r0847Packed 847 r0847Den 2304 404 25 := @join r0847Packed 847 r0847Den 2304 256 148 16 9 r0847S2304N256 r0847S2560N148
theorem r0847Part3 : Budget r0847Packed 847 r0847Den 2304 404 25 := r0847S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
