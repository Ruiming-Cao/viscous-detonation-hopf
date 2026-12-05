import Round2uBatch2553Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2553G144 : Budget r2553Packed 2553 r2553Den 2304 16 1 := by decide +kernel
private theorem r2553G145 : Budget r2553Packed 2553 r2553Den 2320 16 1 := by decide +kernel
private theorem r2553G146 : Budget r2553Packed 2553 r2553Den 2336 16 1 := by decide +kernel
private theorem r2553G147 : Budget r2553Packed 2553 r2553Den 2352 16 1 := by decide +kernel
private theorem r2553G148 : Budget r2553Packed 2553 r2553Den 2368 16 1 := by decide +kernel
private theorem r2553G149 : Budget r2553Packed 2553 r2553Den 2384 16 139 := by decide +kernel
private theorem r2553G150 : Budget r2553Packed 2553 r2553Den 2400 16 55 := by decide +kernel
private theorem r2553G151 : Budget r2553Packed 2553 r2553Den 2416 16 78 := by decide +kernel
private theorem r2553G152 : Budget r2553Packed 2553 r2553Den 2432 16 39 := by decide +kernel
private theorem r2553G153 : Budget r2553Packed 2553 r2553Den 2448 16 52 := by decide +kernel
private theorem r2553G154 : Budget r2553Packed 2553 r2553Den 2464 16 45 := by decide +kernel
private theorem r2553G155 : Budget r2553Packed 2553 r2553Den 2480 16 46 := by decide +kernel
private theorem r2553G156 : Budget r2553Packed 2553 r2553Den 2496 16 103 := by decide +kernel
private theorem r2553G157 : Budget r2553Packed 2553 r2553Den 2512 16 79 := by decide +kernel
private theorem r2553G158 : Budget r2553Packed 2553 r2553Den 2528 16 110 := by decide +kernel
private theorem r2553G159 : Budget r2553Packed 2553 r2553Den 2544 16 168 := by decide +kernel
private theorem r2553G160 : Budget r2553Packed 2553 r2553Den 2560 16 96 := by decide +kernel
private theorem r2553G161 : Budget r2553Packed 2553 r2553Den 2576 16 128 := by decide +kernel
private theorem r2553G162 : Budget r2553Packed 2553 r2553Den 2592 16 159 := by decide +kernel
private theorem r2553G163 : Budget r2553Packed 2553 r2553Den 2608 16 235 := by decide +kernel
private theorem r2553G164 : Budget r2553Packed 2553 r2553Den 2624 16 232 := by decide +kernel
private theorem r2553G165 : Budget r2553Packed 2553 r2553Den 2640 16 520 := by decide +kernel
private theorem r2553G166 : Budget r2553Packed 2553 r2553Den 2656 16 344 := by decide +kernel
private theorem r2553G167 : Budget r2553Packed 2553 r2553Den 2672 16 429 := by decide +kernel
private theorem r2553G168 : Budget r2553Packed 2553 r2553Den 2688 16 9 := by decide +kernel
private theorem r2553G169 : Budget r2553Packed 2553 r2553Den 2704 4 0 := by decide +kernel
private theorem r2553S2304N32 : Budget r2553Packed 2553 r2553Den 2304 32 2 := @join r2553Packed 2553 r2553Den 2304 16 16 1 1 r2553G144 r2553G145
private theorem r2553S2336N32 : Budget r2553Packed 2553 r2553Den 2336 32 2 := @join r2553Packed 2553 r2553Den 2336 16 16 1 1 r2553G146 r2553G147
private theorem r2553S2368N32 : Budget r2553Packed 2553 r2553Den 2368 32 140 := @join r2553Packed 2553 r2553Den 2368 16 16 1 139 r2553G148 r2553G149
private theorem r2553S2400N32 : Budget r2553Packed 2553 r2553Den 2400 32 133 := @join r2553Packed 2553 r2553Den 2400 16 16 55 78 r2553G150 r2553G151
private theorem r2553S2432N32 : Budget r2553Packed 2553 r2553Den 2432 32 91 := @join r2553Packed 2553 r2553Den 2432 16 16 39 52 r2553G152 r2553G153
private theorem r2553S2464N32 : Budget r2553Packed 2553 r2553Den 2464 32 91 := @join r2553Packed 2553 r2553Den 2464 16 16 45 46 r2553G154 r2553G155
private theorem r2553S2496N32 : Budget r2553Packed 2553 r2553Den 2496 32 182 := @join r2553Packed 2553 r2553Den 2496 16 16 103 79 r2553G156 r2553G157
private theorem r2553S2528N32 : Budget r2553Packed 2553 r2553Den 2528 32 278 := @join r2553Packed 2553 r2553Den 2528 16 16 110 168 r2553G158 r2553G159
private theorem r2553S2560N32 : Budget r2553Packed 2553 r2553Den 2560 32 224 := @join r2553Packed 2553 r2553Den 2560 16 16 96 128 r2553G160 r2553G161
private theorem r2553S2592N32 : Budget r2553Packed 2553 r2553Den 2592 32 394 := @join r2553Packed 2553 r2553Den 2592 16 16 159 235 r2553G162 r2553G163
private theorem r2553S2624N32 : Budget r2553Packed 2553 r2553Den 2624 32 752 := @join r2553Packed 2553 r2553Den 2624 16 16 232 520 r2553G164 r2553G165
private theorem r2553S2656N32 : Budget r2553Packed 2553 r2553Den 2656 32 773 := @join r2553Packed 2553 r2553Den 2656 16 16 344 429 r2553G166 r2553G167
private theorem r2553S2688N20 : Budget r2553Packed 2553 r2553Den 2688 20 9 := @join r2553Packed 2553 r2553Den 2688 16 4 9 0 r2553G168 r2553G169
private theorem r2553S2304N64 : Budget r2553Packed 2553 r2553Den 2304 64 4 := @join r2553Packed 2553 r2553Den 2304 32 32 2 2 r2553S2304N32 r2553S2336N32
private theorem r2553S2368N64 : Budget r2553Packed 2553 r2553Den 2368 64 273 := @join r2553Packed 2553 r2553Den 2368 32 32 140 133 r2553S2368N32 r2553S2400N32
private theorem r2553S2432N64 : Budget r2553Packed 2553 r2553Den 2432 64 182 := @join r2553Packed 2553 r2553Den 2432 32 32 91 91 r2553S2432N32 r2553S2464N32
private theorem r2553S2496N64 : Budget r2553Packed 2553 r2553Den 2496 64 460 := @join r2553Packed 2553 r2553Den 2496 32 32 182 278 r2553S2496N32 r2553S2528N32
private theorem r2553S2560N64 : Budget r2553Packed 2553 r2553Den 2560 64 618 := @join r2553Packed 2553 r2553Den 2560 32 32 224 394 r2553S2560N32 r2553S2592N32
private theorem r2553S2624N64 : Budget r2553Packed 2553 r2553Den 2624 64 1525 := @join r2553Packed 2553 r2553Den 2624 32 32 752 773 r2553S2624N32 r2553S2656N32
private theorem r2553S2304N128 : Budget r2553Packed 2553 r2553Den 2304 128 277 := @join r2553Packed 2553 r2553Den 2304 64 64 4 273 r2553S2304N64 r2553S2368N64
private theorem r2553S2432N128 : Budget r2553Packed 2553 r2553Den 2432 128 642 := @join r2553Packed 2553 r2553Den 2432 64 64 182 460 r2553S2432N64 r2553S2496N64
private theorem r2553S2560N128 : Budget r2553Packed 2553 r2553Den 2560 128 2143 := @join r2553Packed 2553 r2553Den 2560 64 64 618 1525 r2553S2560N64 r2553S2624N64
private theorem r2553S2304N256 : Budget r2553Packed 2553 r2553Den 2304 256 919 := @join r2553Packed 2553 r2553Den 2304 128 128 277 642 r2553S2304N128 r2553S2432N128
private theorem r2553S2560N148 : Budget r2553Packed 2553 r2553Den 2560 148 2152 := @join r2553Packed 2553 r2553Den 2560 128 20 2143 9 r2553S2560N128 r2553S2688N20
private theorem r2553S2304N404 : Budget r2553Packed 2553 r2553Den 2304 404 3071 := @join r2553Packed 2553 r2553Den 2304 256 148 919 2152 r2553S2304N256 r2553S2560N148
theorem r2553Part3 : Budget r2553Packed 2553 r2553Den 2304 404 3071 := r2553S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
