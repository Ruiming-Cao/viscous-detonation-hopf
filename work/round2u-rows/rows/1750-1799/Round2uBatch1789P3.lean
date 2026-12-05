import Round2uBatch1789Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1789G144 : Budget r1789Packed 1789 r1789Den 2304 16 1 := by decide +kernel
private theorem r1789G145 : Budget r1789Packed 1789 r1789Den 2320 16 1 := by decide +kernel
private theorem r1789G146 : Budget r1789Packed 1789 r1789Den 2336 16 1 := by decide +kernel
private theorem r1789G147 : Budget r1789Packed 1789 r1789Den 2352 16 1 := by decide +kernel
private theorem r1789G148 : Budget r1789Packed 1789 r1789Den 2368 16 1 := by decide +kernel
private theorem r1789G149 : Budget r1789Packed 1789 r1789Den 2384 16 1 := by decide +kernel
private theorem r1789G150 : Budget r1789Packed 1789 r1789Den 2400 16 1 := by decide +kernel
private theorem r1789G151 : Budget r1789Packed 1789 r1789Den 2416 16 1 := by decide +kernel
private theorem r1789G152 : Budget r1789Packed 1789 r1789Den 2432 16 1 := by decide +kernel
private theorem r1789G153 : Budget r1789Packed 1789 r1789Den 2448 16 1 := by decide +kernel
private theorem r1789G154 : Budget r1789Packed 1789 r1789Den 2464 16 1 := by decide +kernel
private theorem r1789G155 : Budget r1789Packed 1789 r1789Den 2480 16 1 := by decide +kernel
private theorem r1789G156 : Budget r1789Packed 1789 r1789Den 2496 16 1 := by decide +kernel
private theorem r1789G157 : Budget r1789Packed 1789 r1789Den 2512 16 1 := by decide +kernel
private theorem r1789G158 : Budget r1789Packed 1789 r1789Den 2528 16 1 := by decide +kernel
private theorem r1789G159 : Budget r1789Packed 1789 r1789Den 2544 16 1 := by decide +kernel
private theorem r1789G160 : Budget r1789Packed 1789 r1789Den 2560 16 1 := by decide +kernel
private theorem r1789G161 : Budget r1789Packed 1789 r1789Den 2576 16 1 := by decide +kernel
private theorem r1789G162 : Budget r1789Packed 1789 r1789Den 2592 16 1 := by decide +kernel
private theorem r1789G163 : Budget r1789Packed 1789 r1789Den 2608 16 1 := by decide +kernel
private theorem r1789G164 : Budget r1789Packed 1789 r1789Den 2624 16 1 := by decide +kernel
private theorem r1789G165 : Budget r1789Packed 1789 r1789Den 2640 16 1 := by decide +kernel
private theorem r1789G166 : Budget r1789Packed 1789 r1789Den 2656 16 1 := by decide +kernel
private theorem r1789G167 : Budget r1789Packed 1789 r1789Den 2672 16 1 := by decide +kernel
private theorem r1789G168 : Budget r1789Packed 1789 r1789Den 2688 16 1 := by decide +kernel
private theorem r1789G169 : Budget r1789Packed 1789 r1789Den 2704 4 0 := by decide +kernel
private theorem r1789S2304N32 : Budget r1789Packed 1789 r1789Den 2304 32 2 := @join r1789Packed 1789 r1789Den 2304 16 16 1 1 r1789G144 r1789G145
private theorem r1789S2336N32 : Budget r1789Packed 1789 r1789Den 2336 32 2 := @join r1789Packed 1789 r1789Den 2336 16 16 1 1 r1789G146 r1789G147
private theorem r1789S2368N32 : Budget r1789Packed 1789 r1789Den 2368 32 2 := @join r1789Packed 1789 r1789Den 2368 16 16 1 1 r1789G148 r1789G149
private theorem r1789S2400N32 : Budget r1789Packed 1789 r1789Den 2400 32 2 := @join r1789Packed 1789 r1789Den 2400 16 16 1 1 r1789G150 r1789G151
private theorem r1789S2432N32 : Budget r1789Packed 1789 r1789Den 2432 32 2 := @join r1789Packed 1789 r1789Den 2432 16 16 1 1 r1789G152 r1789G153
private theorem r1789S2464N32 : Budget r1789Packed 1789 r1789Den 2464 32 2 := @join r1789Packed 1789 r1789Den 2464 16 16 1 1 r1789G154 r1789G155
private theorem r1789S2496N32 : Budget r1789Packed 1789 r1789Den 2496 32 2 := @join r1789Packed 1789 r1789Den 2496 16 16 1 1 r1789G156 r1789G157
private theorem r1789S2528N32 : Budget r1789Packed 1789 r1789Den 2528 32 2 := @join r1789Packed 1789 r1789Den 2528 16 16 1 1 r1789G158 r1789G159
private theorem r1789S2560N32 : Budget r1789Packed 1789 r1789Den 2560 32 2 := @join r1789Packed 1789 r1789Den 2560 16 16 1 1 r1789G160 r1789G161
private theorem r1789S2592N32 : Budget r1789Packed 1789 r1789Den 2592 32 2 := @join r1789Packed 1789 r1789Den 2592 16 16 1 1 r1789G162 r1789G163
private theorem r1789S2624N32 : Budget r1789Packed 1789 r1789Den 2624 32 2 := @join r1789Packed 1789 r1789Den 2624 16 16 1 1 r1789G164 r1789G165
private theorem r1789S2656N32 : Budget r1789Packed 1789 r1789Den 2656 32 2 := @join r1789Packed 1789 r1789Den 2656 16 16 1 1 r1789G166 r1789G167
private theorem r1789S2688N20 : Budget r1789Packed 1789 r1789Den 2688 20 1 := @join r1789Packed 1789 r1789Den 2688 16 4 1 0 r1789G168 r1789G169
private theorem r1789S2304N64 : Budget r1789Packed 1789 r1789Den 2304 64 4 := @join r1789Packed 1789 r1789Den 2304 32 32 2 2 r1789S2304N32 r1789S2336N32
private theorem r1789S2368N64 : Budget r1789Packed 1789 r1789Den 2368 64 4 := @join r1789Packed 1789 r1789Den 2368 32 32 2 2 r1789S2368N32 r1789S2400N32
private theorem r1789S2432N64 : Budget r1789Packed 1789 r1789Den 2432 64 4 := @join r1789Packed 1789 r1789Den 2432 32 32 2 2 r1789S2432N32 r1789S2464N32
private theorem r1789S2496N64 : Budget r1789Packed 1789 r1789Den 2496 64 4 := @join r1789Packed 1789 r1789Den 2496 32 32 2 2 r1789S2496N32 r1789S2528N32
private theorem r1789S2560N64 : Budget r1789Packed 1789 r1789Den 2560 64 4 := @join r1789Packed 1789 r1789Den 2560 32 32 2 2 r1789S2560N32 r1789S2592N32
private theorem r1789S2624N64 : Budget r1789Packed 1789 r1789Den 2624 64 4 := @join r1789Packed 1789 r1789Den 2624 32 32 2 2 r1789S2624N32 r1789S2656N32
private theorem r1789S2304N128 : Budget r1789Packed 1789 r1789Den 2304 128 8 := @join r1789Packed 1789 r1789Den 2304 64 64 4 4 r1789S2304N64 r1789S2368N64
private theorem r1789S2432N128 : Budget r1789Packed 1789 r1789Den 2432 128 8 := @join r1789Packed 1789 r1789Den 2432 64 64 4 4 r1789S2432N64 r1789S2496N64
private theorem r1789S2560N128 : Budget r1789Packed 1789 r1789Den 2560 128 8 := @join r1789Packed 1789 r1789Den 2560 64 64 4 4 r1789S2560N64 r1789S2624N64
private theorem r1789S2304N256 : Budget r1789Packed 1789 r1789Den 2304 256 16 := @join r1789Packed 1789 r1789Den 2304 128 128 8 8 r1789S2304N128 r1789S2432N128
private theorem r1789S2560N148 : Budget r1789Packed 1789 r1789Den 2560 148 9 := @join r1789Packed 1789 r1789Den 2560 128 20 8 1 r1789S2560N128 r1789S2688N20
private theorem r1789S2304N404 : Budget r1789Packed 1789 r1789Den 2304 404 25 := @join r1789Packed 1789 r1789Den 2304 256 148 16 9 r1789S2304N256 r1789S2560N148
theorem r1789Part3 : Budget r1789Packed 1789 r1789Den 2304 404 25 := r1789S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
