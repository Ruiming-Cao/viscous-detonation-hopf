import Round2uBatch2216Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2216G144 : Budget r2216Packed 2216 r2216Den 2304 16 1 := by decide +kernel
private theorem r2216G145 : Budget r2216Packed 2216 r2216Den 2320 16 1 := by decide +kernel
private theorem r2216G146 : Budget r2216Packed 2216 r2216Den 2336 16 1 := by decide +kernel
private theorem r2216G147 : Budget r2216Packed 2216 r2216Den 2352 16 1 := by decide +kernel
private theorem r2216G148 : Budget r2216Packed 2216 r2216Den 2368 16 1 := by decide +kernel
private theorem r2216G149 : Budget r2216Packed 2216 r2216Den 2384 16 1 := by decide +kernel
private theorem r2216G150 : Budget r2216Packed 2216 r2216Den 2400 16 1 := by decide +kernel
private theorem r2216G151 : Budget r2216Packed 2216 r2216Den 2416 16 1 := by decide +kernel
private theorem r2216G152 : Budget r2216Packed 2216 r2216Den 2432 16 1 := by decide +kernel
private theorem r2216G153 : Budget r2216Packed 2216 r2216Den 2448 16 1 := by decide +kernel
private theorem r2216G154 : Budget r2216Packed 2216 r2216Den 2464 16 1 := by decide +kernel
private theorem r2216G155 : Budget r2216Packed 2216 r2216Den 2480 16 1 := by decide +kernel
private theorem r2216G156 : Budget r2216Packed 2216 r2216Den 2496 16 1 := by decide +kernel
private theorem r2216G157 : Budget r2216Packed 2216 r2216Den 2512 16 1 := by decide +kernel
private theorem r2216G158 : Budget r2216Packed 2216 r2216Den 2528 16 1 := by decide +kernel
private theorem r2216G159 : Budget r2216Packed 2216 r2216Den 2544 16 1 := by decide +kernel
private theorem r2216G160 : Budget r2216Packed 2216 r2216Den 2560 16 1 := by decide +kernel
private theorem r2216G161 : Budget r2216Packed 2216 r2216Den 2576 16 1 := by decide +kernel
private theorem r2216G162 : Budget r2216Packed 2216 r2216Den 2592 16 1 := by decide +kernel
private theorem r2216G163 : Budget r2216Packed 2216 r2216Den 2608 16 1 := by decide +kernel
private theorem r2216G164 : Budget r2216Packed 2216 r2216Den 2624 16 1 := by decide +kernel
private theorem r2216G165 : Budget r2216Packed 2216 r2216Den 2640 16 1 := by decide +kernel
private theorem r2216G166 : Budget r2216Packed 2216 r2216Den 2656 16 1 := by decide +kernel
private theorem r2216G167 : Budget r2216Packed 2216 r2216Den 2672 16 1 := by decide +kernel
private theorem r2216G168 : Budget r2216Packed 2216 r2216Den 2688 16 1 := by decide +kernel
private theorem r2216G169 : Budget r2216Packed 2216 r2216Den 2704 4 0 := by decide +kernel
private theorem r2216S2304N32 : Budget r2216Packed 2216 r2216Den 2304 32 2 := @join r2216Packed 2216 r2216Den 2304 16 16 1 1 r2216G144 r2216G145
private theorem r2216S2336N32 : Budget r2216Packed 2216 r2216Den 2336 32 2 := @join r2216Packed 2216 r2216Den 2336 16 16 1 1 r2216G146 r2216G147
private theorem r2216S2368N32 : Budget r2216Packed 2216 r2216Den 2368 32 2 := @join r2216Packed 2216 r2216Den 2368 16 16 1 1 r2216G148 r2216G149
private theorem r2216S2400N32 : Budget r2216Packed 2216 r2216Den 2400 32 2 := @join r2216Packed 2216 r2216Den 2400 16 16 1 1 r2216G150 r2216G151
private theorem r2216S2432N32 : Budget r2216Packed 2216 r2216Den 2432 32 2 := @join r2216Packed 2216 r2216Den 2432 16 16 1 1 r2216G152 r2216G153
private theorem r2216S2464N32 : Budget r2216Packed 2216 r2216Den 2464 32 2 := @join r2216Packed 2216 r2216Den 2464 16 16 1 1 r2216G154 r2216G155
private theorem r2216S2496N32 : Budget r2216Packed 2216 r2216Den 2496 32 2 := @join r2216Packed 2216 r2216Den 2496 16 16 1 1 r2216G156 r2216G157
private theorem r2216S2528N32 : Budget r2216Packed 2216 r2216Den 2528 32 2 := @join r2216Packed 2216 r2216Den 2528 16 16 1 1 r2216G158 r2216G159
private theorem r2216S2560N32 : Budget r2216Packed 2216 r2216Den 2560 32 2 := @join r2216Packed 2216 r2216Den 2560 16 16 1 1 r2216G160 r2216G161
private theorem r2216S2592N32 : Budget r2216Packed 2216 r2216Den 2592 32 2 := @join r2216Packed 2216 r2216Den 2592 16 16 1 1 r2216G162 r2216G163
private theorem r2216S2624N32 : Budget r2216Packed 2216 r2216Den 2624 32 2 := @join r2216Packed 2216 r2216Den 2624 16 16 1 1 r2216G164 r2216G165
private theorem r2216S2656N32 : Budget r2216Packed 2216 r2216Den 2656 32 2 := @join r2216Packed 2216 r2216Den 2656 16 16 1 1 r2216G166 r2216G167
private theorem r2216S2688N20 : Budget r2216Packed 2216 r2216Den 2688 20 1 := @join r2216Packed 2216 r2216Den 2688 16 4 1 0 r2216G168 r2216G169
private theorem r2216S2304N64 : Budget r2216Packed 2216 r2216Den 2304 64 4 := @join r2216Packed 2216 r2216Den 2304 32 32 2 2 r2216S2304N32 r2216S2336N32
private theorem r2216S2368N64 : Budget r2216Packed 2216 r2216Den 2368 64 4 := @join r2216Packed 2216 r2216Den 2368 32 32 2 2 r2216S2368N32 r2216S2400N32
private theorem r2216S2432N64 : Budget r2216Packed 2216 r2216Den 2432 64 4 := @join r2216Packed 2216 r2216Den 2432 32 32 2 2 r2216S2432N32 r2216S2464N32
private theorem r2216S2496N64 : Budget r2216Packed 2216 r2216Den 2496 64 4 := @join r2216Packed 2216 r2216Den 2496 32 32 2 2 r2216S2496N32 r2216S2528N32
private theorem r2216S2560N64 : Budget r2216Packed 2216 r2216Den 2560 64 4 := @join r2216Packed 2216 r2216Den 2560 32 32 2 2 r2216S2560N32 r2216S2592N32
private theorem r2216S2624N64 : Budget r2216Packed 2216 r2216Den 2624 64 4 := @join r2216Packed 2216 r2216Den 2624 32 32 2 2 r2216S2624N32 r2216S2656N32
private theorem r2216S2304N128 : Budget r2216Packed 2216 r2216Den 2304 128 8 := @join r2216Packed 2216 r2216Den 2304 64 64 4 4 r2216S2304N64 r2216S2368N64
private theorem r2216S2432N128 : Budget r2216Packed 2216 r2216Den 2432 128 8 := @join r2216Packed 2216 r2216Den 2432 64 64 4 4 r2216S2432N64 r2216S2496N64
private theorem r2216S2560N128 : Budget r2216Packed 2216 r2216Den 2560 128 8 := @join r2216Packed 2216 r2216Den 2560 64 64 4 4 r2216S2560N64 r2216S2624N64
private theorem r2216S2304N256 : Budget r2216Packed 2216 r2216Den 2304 256 16 := @join r2216Packed 2216 r2216Den 2304 128 128 8 8 r2216S2304N128 r2216S2432N128
private theorem r2216S2560N148 : Budget r2216Packed 2216 r2216Den 2560 148 9 := @join r2216Packed 2216 r2216Den 2560 128 20 8 1 r2216S2560N128 r2216S2688N20
private theorem r2216S2304N404 : Budget r2216Packed 2216 r2216Den 2304 404 25 := @join r2216Packed 2216 r2216Den 2304 256 148 16 9 r2216S2304N256 r2216S2560N148
theorem r2216Part3 : Budget r2216Packed 2216 r2216Den 2304 404 25 := r2216S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
