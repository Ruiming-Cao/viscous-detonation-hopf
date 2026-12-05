import Round2uBatch2062Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2062G144 : Budget r2062Packed 2062 r2062Den 2304 16 1 := by decide +kernel
private theorem r2062G145 : Budget r2062Packed 2062 r2062Den 2320 16 1 := by decide +kernel
private theorem r2062G146 : Budget r2062Packed 2062 r2062Den 2336 16 1 := by decide +kernel
private theorem r2062G147 : Budget r2062Packed 2062 r2062Den 2352 16 1 := by decide +kernel
private theorem r2062G148 : Budget r2062Packed 2062 r2062Den 2368 16 1 := by decide +kernel
private theorem r2062G149 : Budget r2062Packed 2062 r2062Den 2384 16 1 := by decide +kernel
private theorem r2062G150 : Budget r2062Packed 2062 r2062Den 2400 16 1 := by decide +kernel
private theorem r2062G151 : Budget r2062Packed 2062 r2062Den 2416 16 1 := by decide +kernel
private theorem r2062G152 : Budget r2062Packed 2062 r2062Den 2432 16 1 := by decide +kernel
private theorem r2062G153 : Budget r2062Packed 2062 r2062Den 2448 16 1 := by decide +kernel
private theorem r2062G154 : Budget r2062Packed 2062 r2062Den 2464 16 1 := by decide +kernel
private theorem r2062G155 : Budget r2062Packed 2062 r2062Den 2480 16 1 := by decide +kernel
private theorem r2062G156 : Budget r2062Packed 2062 r2062Den 2496 16 1 := by decide +kernel
private theorem r2062G157 : Budget r2062Packed 2062 r2062Den 2512 16 1 := by decide +kernel
private theorem r2062G158 : Budget r2062Packed 2062 r2062Den 2528 16 1 := by decide +kernel
private theorem r2062G159 : Budget r2062Packed 2062 r2062Den 2544 16 1 := by decide +kernel
private theorem r2062G160 : Budget r2062Packed 2062 r2062Den 2560 16 1 := by decide +kernel
private theorem r2062G161 : Budget r2062Packed 2062 r2062Den 2576 16 1 := by decide +kernel
private theorem r2062G162 : Budget r2062Packed 2062 r2062Den 2592 16 1 := by decide +kernel
private theorem r2062G163 : Budget r2062Packed 2062 r2062Den 2608 16 1 := by decide +kernel
private theorem r2062G164 : Budget r2062Packed 2062 r2062Den 2624 16 1 := by decide +kernel
private theorem r2062G165 : Budget r2062Packed 2062 r2062Den 2640 16 1 := by decide +kernel
private theorem r2062G166 : Budget r2062Packed 2062 r2062Den 2656 16 1 := by decide +kernel
private theorem r2062G167 : Budget r2062Packed 2062 r2062Den 2672 16 1 := by decide +kernel
private theorem r2062G168 : Budget r2062Packed 2062 r2062Den 2688 16 1 := by decide +kernel
private theorem r2062G169 : Budget r2062Packed 2062 r2062Den 2704 4 0 := by decide +kernel
private theorem r2062S2304N32 : Budget r2062Packed 2062 r2062Den 2304 32 2 := @join r2062Packed 2062 r2062Den 2304 16 16 1 1 r2062G144 r2062G145
private theorem r2062S2336N32 : Budget r2062Packed 2062 r2062Den 2336 32 2 := @join r2062Packed 2062 r2062Den 2336 16 16 1 1 r2062G146 r2062G147
private theorem r2062S2368N32 : Budget r2062Packed 2062 r2062Den 2368 32 2 := @join r2062Packed 2062 r2062Den 2368 16 16 1 1 r2062G148 r2062G149
private theorem r2062S2400N32 : Budget r2062Packed 2062 r2062Den 2400 32 2 := @join r2062Packed 2062 r2062Den 2400 16 16 1 1 r2062G150 r2062G151
private theorem r2062S2432N32 : Budget r2062Packed 2062 r2062Den 2432 32 2 := @join r2062Packed 2062 r2062Den 2432 16 16 1 1 r2062G152 r2062G153
private theorem r2062S2464N32 : Budget r2062Packed 2062 r2062Den 2464 32 2 := @join r2062Packed 2062 r2062Den 2464 16 16 1 1 r2062G154 r2062G155
private theorem r2062S2496N32 : Budget r2062Packed 2062 r2062Den 2496 32 2 := @join r2062Packed 2062 r2062Den 2496 16 16 1 1 r2062G156 r2062G157
private theorem r2062S2528N32 : Budget r2062Packed 2062 r2062Den 2528 32 2 := @join r2062Packed 2062 r2062Den 2528 16 16 1 1 r2062G158 r2062G159
private theorem r2062S2560N32 : Budget r2062Packed 2062 r2062Den 2560 32 2 := @join r2062Packed 2062 r2062Den 2560 16 16 1 1 r2062G160 r2062G161
private theorem r2062S2592N32 : Budget r2062Packed 2062 r2062Den 2592 32 2 := @join r2062Packed 2062 r2062Den 2592 16 16 1 1 r2062G162 r2062G163
private theorem r2062S2624N32 : Budget r2062Packed 2062 r2062Den 2624 32 2 := @join r2062Packed 2062 r2062Den 2624 16 16 1 1 r2062G164 r2062G165
private theorem r2062S2656N32 : Budget r2062Packed 2062 r2062Den 2656 32 2 := @join r2062Packed 2062 r2062Den 2656 16 16 1 1 r2062G166 r2062G167
private theorem r2062S2688N20 : Budget r2062Packed 2062 r2062Den 2688 20 1 := @join r2062Packed 2062 r2062Den 2688 16 4 1 0 r2062G168 r2062G169
private theorem r2062S2304N64 : Budget r2062Packed 2062 r2062Den 2304 64 4 := @join r2062Packed 2062 r2062Den 2304 32 32 2 2 r2062S2304N32 r2062S2336N32
private theorem r2062S2368N64 : Budget r2062Packed 2062 r2062Den 2368 64 4 := @join r2062Packed 2062 r2062Den 2368 32 32 2 2 r2062S2368N32 r2062S2400N32
private theorem r2062S2432N64 : Budget r2062Packed 2062 r2062Den 2432 64 4 := @join r2062Packed 2062 r2062Den 2432 32 32 2 2 r2062S2432N32 r2062S2464N32
private theorem r2062S2496N64 : Budget r2062Packed 2062 r2062Den 2496 64 4 := @join r2062Packed 2062 r2062Den 2496 32 32 2 2 r2062S2496N32 r2062S2528N32
private theorem r2062S2560N64 : Budget r2062Packed 2062 r2062Den 2560 64 4 := @join r2062Packed 2062 r2062Den 2560 32 32 2 2 r2062S2560N32 r2062S2592N32
private theorem r2062S2624N64 : Budget r2062Packed 2062 r2062Den 2624 64 4 := @join r2062Packed 2062 r2062Den 2624 32 32 2 2 r2062S2624N32 r2062S2656N32
private theorem r2062S2304N128 : Budget r2062Packed 2062 r2062Den 2304 128 8 := @join r2062Packed 2062 r2062Den 2304 64 64 4 4 r2062S2304N64 r2062S2368N64
private theorem r2062S2432N128 : Budget r2062Packed 2062 r2062Den 2432 128 8 := @join r2062Packed 2062 r2062Den 2432 64 64 4 4 r2062S2432N64 r2062S2496N64
private theorem r2062S2560N128 : Budget r2062Packed 2062 r2062Den 2560 128 8 := @join r2062Packed 2062 r2062Den 2560 64 64 4 4 r2062S2560N64 r2062S2624N64
private theorem r2062S2304N256 : Budget r2062Packed 2062 r2062Den 2304 256 16 := @join r2062Packed 2062 r2062Den 2304 128 128 8 8 r2062S2304N128 r2062S2432N128
private theorem r2062S2560N148 : Budget r2062Packed 2062 r2062Den 2560 148 9 := @join r2062Packed 2062 r2062Den 2560 128 20 8 1 r2062S2560N128 r2062S2688N20
private theorem r2062S2304N404 : Budget r2062Packed 2062 r2062Den 2304 404 25 := @join r2062Packed 2062 r2062Den 2304 256 148 16 9 r2062S2304N256 r2062S2560N148
theorem r2062Part3 : Budget r2062Packed 2062 r2062Den 2304 404 25 := r2062S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
