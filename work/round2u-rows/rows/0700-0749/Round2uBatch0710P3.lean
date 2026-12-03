import Round2uBatch0710Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0710G144 : Budget r0710Packed 710 r0710Den 2304 16 2 := by decide +kernel
private theorem r0710G145 : Budget r0710Packed 710 r0710Den 2320 16 1 := by decide +kernel
private theorem r0710G146 : Budget r0710Packed 710 r0710Den 2336 16 1 := by decide +kernel
private theorem r0710G147 : Budget r0710Packed 710 r0710Den 2352 16 1 := by decide +kernel
private theorem r0710G148 : Budget r0710Packed 710 r0710Den 2368 16 1 := by decide +kernel
private theorem r0710G149 : Budget r0710Packed 710 r0710Den 2384 16 1 := by decide +kernel
private theorem r0710G150 : Budget r0710Packed 710 r0710Den 2400 16 1 := by decide +kernel
private theorem r0710G151 : Budget r0710Packed 710 r0710Den 2416 16 1 := by decide +kernel
private theorem r0710G152 : Budget r0710Packed 710 r0710Den 2432 16 1 := by decide +kernel
private theorem r0710G153 : Budget r0710Packed 710 r0710Den 2448 16 1 := by decide +kernel
private theorem r0710G154 : Budget r0710Packed 710 r0710Den 2464 16 1 := by decide +kernel
private theorem r0710G155 : Budget r0710Packed 710 r0710Den 2480 16 1 := by decide +kernel
private theorem r0710G156 : Budget r0710Packed 710 r0710Den 2496 16 1 := by decide +kernel
private theorem r0710G157 : Budget r0710Packed 710 r0710Den 2512 16 1 := by decide +kernel
private theorem r0710G158 : Budget r0710Packed 710 r0710Den 2528 16 1 := by decide +kernel
private theorem r0710G159 : Budget r0710Packed 710 r0710Den 2544 16 1 := by decide +kernel
private theorem r0710G160 : Budget r0710Packed 710 r0710Den 2560 16 1 := by decide +kernel
private theorem r0710G161 : Budget r0710Packed 710 r0710Den 2576 16 1 := by decide +kernel
private theorem r0710G162 : Budget r0710Packed 710 r0710Den 2592 16 1 := by decide +kernel
private theorem r0710G163 : Budget r0710Packed 710 r0710Den 2608 16 1 := by decide +kernel
private theorem r0710G164 : Budget r0710Packed 710 r0710Den 2624 16 1 := by decide +kernel
private theorem r0710G165 : Budget r0710Packed 710 r0710Den 2640 16 1 := by decide +kernel
private theorem r0710G166 : Budget r0710Packed 710 r0710Den 2656 16 1 := by decide +kernel
private theorem r0710G167 : Budget r0710Packed 710 r0710Den 2672 16 1 := by decide +kernel
private theorem r0710G168 : Budget r0710Packed 710 r0710Den 2688 16 1 := by decide +kernel
private theorem r0710G169 : Budget r0710Packed 710 r0710Den 2704 4 0 := by decide +kernel
private theorem r0710S2304N32 : Budget r0710Packed 710 r0710Den 2304 32 3 := @join r0710Packed 710 r0710Den 2304 16 16 2 1 r0710G144 r0710G145
private theorem r0710S2336N32 : Budget r0710Packed 710 r0710Den 2336 32 2 := @join r0710Packed 710 r0710Den 2336 16 16 1 1 r0710G146 r0710G147
private theorem r0710S2368N32 : Budget r0710Packed 710 r0710Den 2368 32 2 := @join r0710Packed 710 r0710Den 2368 16 16 1 1 r0710G148 r0710G149
private theorem r0710S2400N32 : Budget r0710Packed 710 r0710Den 2400 32 2 := @join r0710Packed 710 r0710Den 2400 16 16 1 1 r0710G150 r0710G151
private theorem r0710S2432N32 : Budget r0710Packed 710 r0710Den 2432 32 2 := @join r0710Packed 710 r0710Den 2432 16 16 1 1 r0710G152 r0710G153
private theorem r0710S2464N32 : Budget r0710Packed 710 r0710Den 2464 32 2 := @join r0710Packed 710 r0710Den 2464 16 16 1 1 r0710G154 r0710G155
private theorem r0710S2496N32 : Budget r0710Packed 710 r0710Den 2496 32 2 := @join r0710Packed 710 r0710Den 2496 16 16 1 1 r0710G156 r0710G157
private theorem r0710S2528N32 : Budget r0710Packed 710 r0710Den 2528 32 2 := @join r0710Packed 710 r0710Den 2528 16 16 1 1 r0710G158 r0710G159
private theorem r0710S2560N32 : Budget r0710Packed 710 r0710Den 2560 32 2 := @join r0710Packed 710 r0710Den 2560 16 16 1 1 r0710G160 r0710G161
private theorem r0710S2592N32 : Budget r0710Packed 710 r0710Den 2592 32 2 := @join r0710Packed 710 r0710Den 2592 16 16 1 1 r0710G162 r0710G163
private theorem r0710S2624N32 : Budget r0710Packed 710 r0710Den 2624 32 2 := @join r0710Packed 710 r0710Den 2624 16 16 1 1 r0710G164 r0710G165
private theorem r0710S2656N32 : Budget r0710Packed 710 r0710Den 2656 32 2 := @join r0710Packed 710 r0710Den 2656 16 16 1 1 r0710G166 r0710G167
private theorem r0710S2688N20 : Budget r0710Packed 710 r0710Den 2688 20 1 := @join r0710Packed 710 r0710Den 2688 16 4 1 0 r0710G168 r0710G169
private theorem r0710S2304N64 : Budget r0710Packed 710 r0710Den 2304 64 5 := @join r0710Packed 710 r0710Den 2304 32 32 3 2 r0710S2304N32 r0710S2336N32
private theorem r0710S2368N64 : Budget r0710Packed 710 r0710Den 2368 64 4 := @join r0710Packed 710 r0710Den 2368 32 32 2 2 r0710S2368N32 r0710S2400N32
private theorem r0710S2432N64 : Budget r0710Packed 710 r0710Den 2432 64 4 := @join r0710Packed 710 r0710Den 2432 32 32 2 2 r0710S2432N32 r0710S2464N32
private theorem r0710S2496N64 : Budget r0710Packed 710 r0710Den 2496 64 4 := @join r0710Packed 710 r0710Den 2496 32 32 2 2 r0710S2496N32 r0710S2528N32
private theorem r0710S2560N64 : Budget r0710Packed 710 r0710Den 2560 64 4 := @join r0710Packed 710 r0710Den 2560 32 32 2 2 r0710S2560N32 r0710S2592N32
private theorem r0710S2624N64 : Budget r0710Packed 710 r0710Den 2624 64 4 := @join r0710Packed 710 r0710Den 2624 32 32 2 2 r0710S2624N32 r0710S2656N32
private theorem r0710S2304N128 : Budget r0710Packed 710 r0710Den 2304 128 9 := @join r0710Packed 710 r0710Den 2304 64 64 5 4 r0710S2304N64 r0710S2368N64
private theorem r0710S2432N128 : Budget r0710Packed 710 r0710Den 2432 128 8 := @join r0710Packed 710 r0710Den 2432 64 64 4 4 r0710S2432N64 r0710S2496N64
private theorem r0710S2560N128 : Budget r0710Packed 710 r0710Den 2560 128 8 := @join r0710Packed 710 r0710Den 2560 64 64 4 4 r0710S2560N64 r0710S2624N64
private theorem r0710S2304N256 : Budget r0710Packed 710 r0710Den 2304 256 17 := @join r0710Packed 710 r0710Den 2304 128 128 9 8 r0710S2304N128 r0710S2432N128
private theorem r0710S2560N148 : Budget r0710Packed 710 r0710Den 2560 148 9 := @join r0710Packed 710 r0710Den 2560 128 20 8 1 r0710S2560N128 r0710S2688N20
private theorem r0710S2304N404 : Budget r0710Packed 710 r0710Den 2304 404 26 := @join r0710Packed 710 r0710Den 2304 256 148 17 9 r0710S2304N256 r0710S2560N148
theorem r0710Part3 : Budget r0710Packed 710 r0710Den 2304 404 26 := r0710S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
