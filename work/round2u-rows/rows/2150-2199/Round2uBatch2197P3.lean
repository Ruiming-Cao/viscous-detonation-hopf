import Round2uBatch2197Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2197G144 : Budget r2197Packed 2197 r2197Den 2304 16 2 := by decide +kernel
private theorem r2197G145 : Budget r2197Packed 2197 r2197Den 2320 16 2 := by decide +kernel
private theorem r2197G146 : Budget r2197Packed 2197 r2197Den 2336 16 1 := by decide +kernel
private theorem r2197G147 : Budget r2197Packed 2197 r2197Den 2352 16 1 := by decide +kernel
private theorem r2197G148 : Budget r2197Packed 2197 r2197Den 2368 16 1 := by decide +kernel
private theorem r2197G149 : Budget r2197Packed 2197 r2197Den 2384 16 1 := by decide +kernel
private theorem r2197G150 : Budget r2197Packed 2197 r2197Den 2400 16 1 := by decide +kernel
private theorem r2197G151 : Budget r2197Packed 2197 r2197Den 2416 16 1 := by decide +kernel
private theorem r2197G152 : Budget r2197Packed 2197 r2197Den 2432 16 1 := by decide +kernel
private theorem r2197G153 : Budget r2197Packed 2197 r2197Den 2448 16 1 := by decide +kernel
private theorem r2197G154 : Budget r2197Packed 2197 r2197Den 2464 16 1 := by decide +kernel
private theorem r2197G155 : Budget r2197Packed 2197 r2197Den 2480 16 1 := by decide +kernel
private theorem r2197G156 : Budget r2197Packed 2197 r2197Den 2496 16 1 := by decide +kernel
private theorem r2197G157 : Budget r2197Packed 2197 r2197Den 2512 16 1 := by decide +kernel
private theorem r2197G158 : Budget r2197Packed 2197 r2197Den 2528 16 1 := by decide +kernel
private theorem r2197G159 : Budget r2197Packed 2197 r2197Den 2544 16 1 := by decide +kernel
private theorem r2197G160 : Budget r2197Packed 2197 r2197Den 2560 16 1 := by decide +kernel
private theorem r2197G161 : Budget r2197Packed 2197 r2197Den 2576 16 1 := by decide +kernel
private theorem r2197G162 : Budget r2197Packed 2197 r2197Den 2592 16 1 := by decide +kernel
private theorem r2197G163 : Budget r2197Packed 2197 r2197Den 2608 16 1 := by decide +kernel
private theorem r2197G164 : Budget r2197Packed 2197 r2197Den 2624 16 1 := by decide +kernel
private theorem r2197G165 : Budget r2197Packed 2197 r2197Den 2640 16 1 := by decide +kernel
private theorem r2197G166 : Budget r2197Packed 2197 r2197Den 2656 16 2 := by decide +kernel
private theorem r2197G167 : Budget r2197Packed 2197 r2197Den 2672 16 1 := by decide +kernel
private theorem r2197G168 : Budget r2197Packed 2197 r2197Den 2688 16 1 := by decide +kernel
private theorem r2197G169 : Budget r2197Packed 2197 r2197Den 2704 4 0 := by decide +kernel
private theorem r2197S2304N32 : Budget r2197Packed 2197 r2197Den 2304 32 4 := @join r2197Packed 2197 r2197Den 2304 16 16 2 2 r2197G144 r2197G145
private theorem r2197S2336N32 : Budget r2197Packed 2197 r2197Den 2336 32 2 := @join r2197Packed 2197 r2197Den 2336 16 16 1 1 r2197G146 r2197G147
private theorem r2197S2368N32 : Budget r2197Packed 2197 r2197Den 2368 32 2 := @join r2197Packed 2197 r2197Den 2368 16 16 1 1 r2197G148 r2197G149
private theorem r2197S2400N32 : Budget r2197Packed 2197 r2197Den 2400 32 2 := @join r2197Packed 2197 r2197Den 2400 16 16 1 1 r2197G150 r2197G151
private theorem r2197S2432N32 : Budget r2197Packed 2197 r2197Den 2432 32 2 := @join r2197Packed 2197 r2197Den 2432 16 16 1 1 r2197G152 r2197G153
private theorem r2197S2464N32 : Budget r2197Packed 2197 r2197Den 2464 32 2 := @join r2197Packed 2197 r2197Den 2464 16 16 1 1 r2197G154 r2197G155
private theorem r2197S2496N32 : Budget r2197Packed 2197 r2197Den 2496 32 2 := @join r2197Packed 2197 r2197Den 2496 16 16 1 1 r2197G156 r2197G157
private theorem r2197S2528N32 : Budget r2197Packed 2197 r2197Den 2528 32 2 := @join r2197Packed 2197 r2197Den 2528 16 16 1 1 r2197G158 r2197G159
private theorem r2197S2560N32 : Budget r2197Packed 2197 r2197Den 2560 32 2 := @join r2197Packed 2197 r2197Den 2560 16 16 1 1 r2197G160 r2197G161
private theorem r2197S2592N32 : Budget r2197Packed 2197 r2197Den 2592 32 2 := @join r2197Packed 2197 r2197Den 2592 16 16 1 1 r2197G162 r2197G163
private theorem r2197S2624N32 : Budget r2197Packed 2197 r2197Den 2624 32 2 := @join r2197Packed 2197 r2197Den 2624 16 16 1 1 r2197G164 r2197G165
private theorem r2197S2656N32 : Budget r2197Packed 2197 r2197Den 2656 32 3 := @join r2197Packed 2197 r2197Den 2656 16 16 2 1 r2197G166 r2197G167
private theorem r2197S2688N20 : Budget r2197Packed 2197 r2197Den 2688 20 1 := @join r2197Packed 2197 r2197Den 2688 16 4 1 0 r2197G168 r2197G169
private theorem r2197S2304N64 : Budget r2197Packed 2197 r2197Den 2304 64 6 := @join r2197Packed 2197 r2197Den 2304 32 32 4 2 r2197S2304N32 r2197S2336N32
private theorem r2197S2368N64 : Budget r2197Packed 2197 r2197Den 2368 64 4 := @join r2197Packed 2197 r2197Den 2368 32 32 2 2 r2197S2368N32 r2197S2400N32
private theorem r2197S2432N64 : Budget r2197Packed 2197 r2197Den 2432 64 4 := @join r2197Packed 2197 r2197Den 2432 32 32 2 2 r2197S2432N32 r2197S2464N32
private theorem r2197S2496N64 : Budget r2197Packed 2197 r2197Den 2496 64 4 := @join r2197Packed 2197 r2197Den 2496 32 32 2 2 r2197S2496N32 r2197S2528N32
private theorem r2197S2560N64 : Budget r2197Packed 2197 r2197Den 2560 64 4 := @join r2197Packed 2197 r2197Den 2560 32 32 2 2 r2197S2560N32 r2197S2592N32
private theorem r2197S2624N64 : Budget r2197Packed 2197 r2197Den 2624 64 5 := @join r2197Packed 2197 r2197Den 2624 32 32 2 3 r2197S2624N32 r2197S2656N32
private theorem r2197S2304N128 : Budget r2197Packed 2197 r2197Den 2304 128 10 := @join r2197Packed 2197 r2197Den 2304 64 64 6 4 r2197S2304N64 r2197S2368N64
private theorem r2197S2432N128 : Budget r2197Packed 2197 r2197Den 2432 128 8 := @join r2197Packed 2197 r2197Den 2432 64 64 4 4 r2197S2432N64 r2197S2496N64
private theorem r2197S2560N128 : Budget r2197Packed 2197 r2197Den 2560 128 9 := @join r2197Packed 2197 r2197Den 2560 64 64 4 5 r2197S2560N64 r2197S2624N64
private theorem r2197S2304N256 : Budget r2197Packed 2197 r2197Den 2304 256 18 := @join r2197Packed 2197 r2197Den 2304 128 128 10 8 r2197S2304N128 r2197S2432N128
private theorem r2197S2560N148 : Budget r2197Packed 2197 r2197Den 2560 148 10 := @join r2197Packed 2197 r2197Den 2560 128 20 9 1 r2197S2560N128 r2197S2688N20
private theorem r2197S2304N404 : Budget r2197Packed 2197 r2197Den 2304 404 28 := @join r2197Packed 2197 r2197Den 2304 256 148 18 10 r2197S2304N256 r2197S2560N148
theorem r2197Part3 : Budget r2197Packed 2197 r2197Den 2304 404 28 := r2197S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
