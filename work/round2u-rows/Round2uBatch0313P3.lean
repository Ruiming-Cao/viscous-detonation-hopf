import Round2uBatch0313Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0313G144 : Budget r0313Packed 313 r0313Den 2304 16 1 := by decide +kernel
private theorem r0313G145 : Budget r0313Packed 313 r0313Den 2320 16 1 := by decide +kernel
private theorem r0313G146 : Budget r0313Packed 313 r0313Den 2336 16 1 := by decide +kernel
private theorem r0313G147 : Budget r0313Packed 313 r0313Den 2352 16 1 := by decide +kernel
private theorem r0313G148 : Budget r0313Packed 313 r0313Den 2368 16 1 := by decide +kernel
private theorem r0313G149 : Budget r0313Packed 313 r0313Den 2384 16 1 := by decide +kernel
private theorem r0313G150 : Budget r0313Packed 313 r0313Den 2400 16 1 := by decide +kernel
private theorem r0313G151 : Budget r0313Packed 313 r0313Den 2416 16 1 := by decide +kernel
private theorem r0313G152 : Budget r0313Packed 313 r0313Den 2432 16 1 := by decide +kernel
private theorem r0313G153 : Budget r0313Packed 313 r0313Den 2448 16 1 := by decide +kernel
private theorem r0313G154 : Budget r0313Packed 313 r0313Den 2464 16 1 := by decide +kernel
private theorem r0313G155 : Budget r0313Packed 313 r0313Den 2480 16 1 := by decide +kernel
private theorem r0313G156 : Budget r0313Packed 313 r0313Den 2496 16 1 := by decide +kernel
private theorem r0313G157 : Budget r0313Packed 313 r0313Den 2512 16 1 := by decide +kernel
private theorem r0313G158 : Budget r0313Packed 313 r0313Den 2528 16 1 := by decide +kernel
private theorem r0313G159 : Budget r0313Packed 313 r0313Den 2544 16 1 := by decide +kernel
private theorem r0313G160 : Budget r0313Packed 313 r0313Den 2560 16 1 := by decide +kernel
private theorem r0313G161 : Budget r0313Packed 313 r0313Den 2576 16 1 := by decide +kernel
private theorem r0313G162 : Budget r0313Packed 313 r0313Den 2592 16 1 := by decide +kernel
private theorem r0313G163 : Budget r0313Packed 313 r0313Den 2608 16 1 := by decide +kernel
private theorem r0313G164 : Budget r0313Packed 313 r0313Den 2624 16 1 := by decide +kernel
private theorem r0313G165 : Budget r0313Packed 313 r0313Den 2640 16 1 := by decide +kernel
private theorem r0313G166 : Budget r0313Packed 313 r0313Den 2656 16 1 := by decide +kernel
private theorem r0313G167 : Budget r0313Packed 313 r0313Den 2672 16 1 := by decide +kernel
private theorem r0313G168 : Budget r0313Packed 313 r0313Den 2688 16 1 := by decide +kernel
private theorem r0313G169 : Budget r0313Packed 313 r0313Den 2704 4 0 := by decide +kernel
private theorem r0313S2304N32 : Budget r0313Packed 313 r0313Den 2304 32 2 := @join r0313Packed 313 r0313Den 2304 16 16 1 1 r0313G144 r0313G145
private theorem r0313S2336N32 : Budget r0313Packed 313 r0313Den 2336 32 2 := @join r0313Packed 313 r0313Den 2336 16 16 1 1 r0313G146 r0313G147
private theorem r0313S2368N32 : Budget r0313Packed 313 r0313Den 2368 32 2 := @join r0313Packed 313 r0313Den 2368 16 16 1 1 r0313G148 r0313G149
private theorem r0313S2400N32 : Budget r0313Packed 313 r0313Den 2400 32 2 := @join r0313Packed 313 r0313Den 2400 16 16 1 1 r0313G150 r0313G151
private theorem r0313S2432N32 : Budget r0313Packed 313 r0313Den 2432 32 2 := @join r0313Packed 313 r0313Den 2432 16 16 1 1 r0313G152 r0313G153
private theorem r0313S2464N32 : Budget r0313Packed 313 r0313Den 2464 32 2 := @join r0313Packed 313 r0313Den 2464 16 16 1 1 r0313G154 r0313G155
private theorem r0313S2496N32 : Budget r0313Packed 313 r0313Den 2496 32 2 := @join r0313Packed 313 r0313Den 2496 16 16 1 1 r0313G156 r0313G157
private theorem r0313S2528N32 : Budget r0313Packed 313 r0313Den 2528 32 2 := @join r0313Packed 313 r0313Den 2528 16 16 1 1 r0313G158 r0313G159
private theorem r0313S2560N32 : Budget r0313Packed 313 r0313Den 2560 32 2 := @join r0313Packed 313 r0313Den 2560 16 16 1 1 r0313G160 r0313G161
private theorem r0313S2592N32 : Budget r0313Packed 313 r0313Den 2592 32 2 := @join r0313Packed 313 r0313Den 2592 16 16 1 1 r0313G162 r0313G163
private theorem r0313S2624N32 : Budget r0313Packed 313 r0313Den 2624 32 2 := @join r0313Packed 313 r0313Den 2624 16 16 1 1 r0313G164 r0313G165
private theorem r0313S2656N32 : Budget r0313Packed 313 r0313Den 2656 32 2 := @join r0313Packed 313 r0313Den 2656 16 16 1 1 r0313G166 r0313G167
private theorem r0313S2688N20 : Budget r0313Packed 313 r0313Den 2688 20 1 := @join r0313Packed 313 r0313Den 2688 16 4 1 0 r0313G168 r0313G169
private theorem r0313S2304N64 : Budget r0313Packed 313 r0313Den 2304 64 4 := @join r0313Packed 313 r0313Den 2304 32 32 2 2 r0313S2304N32 r0313S2336N32
private theorem r0313S2368N64 : Budget r0313Packed 313 r0313Den 2368 64 4 := @join r0313Packed 313 r0313Den 2368 32 32 2 2 r0313S2368N32 r0313S2400N32
private theorem r0313S2432N64 : Budget r0313Packed 313 r0313Den 2432 64 4 := @join r0313Packed 313 r0313Den 2432 32 32 2 2 r0313S2432N32 r0313S2464N32
private theorem r0313S2496N64 : Budget r0313Packed 313 r0313Den 2496 64 4 := @join r0313Packed 313 r0313Den 2496 32 32 2 2 r0313S2496N32 r0313S2528N32
private theorem r0313S2560N64 : Budget r0313Packed 313 r0313Den 2560 64 4 := @join r0313Packed 313 r0313Den 2560 32 32 2 2 r0313S2560N32 r0313S2592N32
private theorem r0313S2624N64 : Budget r0313Packed 313 r0313Den 2624 64 4 := @join r0313Packed 313 r0313Den 2624 32 32 2 2 r0313S2624N32 r0313S2656N32
private theorem r0313S2304N128 : Budget r0313Packed 313 r0313Den 2304 128 8 := @join r0313Packed 313 r0313Den 2304 64 64 4 4 r0313S2304N64 r0313S2368N64
private theorem r0313S2432N128 : Budget r0313Packed 313 r0313Den 2432 128 8 := @join r0313Packed 313 r0313Den 2432 64 64 4 4 r0313S2432N64 r0313S2496N64
private theorem r0313S2560N128 : Budget r0313Packed 313 r0313Den 2560 128 8 := @join r0313Packed 313 r0313Den 2560 64 64 4 4 r0313S2560N64 r0313S2624N64
private theorem r0313S2304N256 : Budget r0313Packed 313 r0313Den 2304 256 16 := @join r0313Packed 313 r0313Den 2304 128 128 8 8 r0313S2304N128 r0313S2432N128
private theorem r0313S2560N148 : Budget r0313Packed 313 r0313Den 2560 148 9 := @join r0313Packed 313 r0313Den 2560 128 20 8 1 r0313S2560N128 r0313S2688N20
private theorem r0313S2304N404 : Budget r0313Packed 313 r0313Den 2304 404 25 := @join r0313Packed 313 r0313Den 2304 256 148 16 9 r0313S2304N256 r0313S2560N148
theorem r0313Part3 : Budget r0313Packed 313 r0313Den 2304 404 25 := r0313S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
